import { HttpException, HttpStatus } from '@nestjs/common';

import { HttpExceptionFilter } from './http-exception.filter';

describe('HttpExceptionFilter', () => {
  let filter: HttpExceptionFilter;
  let mockJson: jest.Mock;
  let mockStatus: jest.Mock;
  let host: any;

  beforeEach(() => {
    filter = new HttpExceptionFilter();
    mockJson = jest.fn();
    mockStatus = jest.fn().mockReturnValue({ json: mockJson });
    host = {
      switchToHttp: () => ({
        getResponse: () => ({ status: mockStatus }),
        getRequest: () => ({ method: 'GET', url: '/test' }),
      }),
    };
  });

  it('returns proper status and message for HttpException', () => {
    const exception = new HttpException('Not found', HttpStatus.NOT_FOUND);

    filter.catch(exception, host);

    expect(mockStatus).toHaveBeenCalledWith(404);
    expect(mockJson).toHaveBeenCalledWith({ error: 'Not found' });
  });

  it('joins array messages from ValidationPipe', () => {
    const exception = new HttpException(
      { statusCode: 400, message: ['field1 required', 'field2 invalid'], error: 'Bad Request' },
      HttpStatus.BAD_REQUEST,
    );

    filter.catch(exception, host);

    expect(mockStatus).toHaveBeenCalledWith(400);
    expect(mockJson).toHaveBeenCalledWith({ error: 'field1 required, field2 invalid' });
  });

  it('returns 400 for SyntaxError with status 400 (malformed JSON)', () => {
    const err = new SyntaxError('Unexpected token');
    (err as any).status = 400;

    filter.catch(err, host);

    expect(mockStatus).toHaveBeenCalledWith(400);
    expect(mockJson).toHaveBeenCalledWith({ error: 'Format request body tidak valid' });
  });

  it('returns 500 with generic message for unknown errors', () => {
    filter.catch(new Error('kaboom'), host);

    expect(mockStatus).toHaveBeenCalledWith(500);
    expect(mockJson).toHaveBeenCalledWith({ error: 'Terjadi kesalahan pada server' });
  });

  it('returns generic message for HttpException with 500 status', () => {
    const exception = new HttpException('secret DB info', HttpStatus.INTERNAL_SERVER_ERROR);

    filter.catch(exception, host);

    expect(mockStatus).toHaveBeenCalledWith(500);
    expect(mockJson).toHaveBeenCalledWith({ error: 'Terjadi kesalahan pada server' });
  });

  it('does NOT leak stack traces in response', () => {
    const err = new Error('sensitive stack');
    err.stack = 'Error: sensitive stack\n    at Object.<anonymous> (/app/src/secret.ts:42:13)';

    filter.catch(err, host);

    const responseBody = mockJson.mock.calls[0][0];
    expect(responseBody.error).not.toContain('stack');
    expect(responseBody.error).not.toContain('/app/src');
    expect(responseBody.error).toBe('Terjadi kesalahan pada server');
  });

  it('handles non-Error unknown exceptions', () => {
    filter.catch('random string', host);

    expect(mockStatus).toHaveBeenCalledWith(500);
    expect(mockJson).toHaveBeenCalledWith({ error: 'Terjadi kesalahan pada server' });
  });

  it('handles HttpException with object response containing message string', () => {
    const exception = new HttpException({ message: 'Custom msg', statusCode: 403 }, HttpStatus.FORBIDDEN);

    filter.catch(exception, host);

    expect(mockStatus).toHaveBeenCalledWith(403);
    expect(mockJson).toHaveBeenCalledWith({ error: 'Custom msg' });
  });
});
