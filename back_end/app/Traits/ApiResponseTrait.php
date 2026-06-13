<?php

namespace App\Traits;

trait ApiResponseTrait
{
    protected function successResponse($data = null, $message = 'Success', $code = 200)
    {
        return response()->json([
            'success' => true,
            'message' => $message,
            'data' => $data,
            'errors' => null

        ], $code);
    }

    protected function errorResponse($message = 'Error', $code = 400)
    {
        return response()->json([
            'message' => $message,
            'status' => $code
        ], $code);
    }
}
