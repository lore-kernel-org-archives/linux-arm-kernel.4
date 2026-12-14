Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76BE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ufBZu6u;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WO5HKnEs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YYWY5PD4i+S4sI+pgm+qNYLi+UD//v+qVz2ei1VDrPA=; b=4ufBZu6uUC9A8XiXpAaBJUANmY
	sg+yO1hzzqBuwWbAOm7HfaMxZ4adxU9CJDmERNib18EWUi1AAJlEsVTDQf3GkfDlutZXvIitzTsiz
	7iZ/hY+pwdN2bEXlqK7ZNVNyur2p6Itk9iQSg7dihSCVaekcN0Fxh+b/ianoqBu0gTHNzLrn1IzOk
	sEqXDhO/Wx7lukQDQzgqM9vmQR9XEdA+DlMekYiEEuwVFwAG8OU0w+5LZ/Bn3CFHaisQUgu2lrpQd
	MvZv4yOtSTzlla5qmklJ8pG0Qlsj9Jtu+ka5JEfhaENQC84OSDdI+xh9RjwtLbqqMhkXfWlIM7IfD
	q/KBTxVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Nh-000000087Hj-35V5;
	Mon, 14 Dec 2026 15:54:29 +0000
Received: from mail-pl1-x661.google.com ([2607:f8b0:4864:20::661])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Ne-000000087Gx-0oQa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:54:27 +0000
Received: by mail-pl1-x661.google.com with SMTP id d9443c01a7336-2f49818eabfso25111175ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:54:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263665; x=1797868465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YYWY5PD4i+S4sI+pgm+qNYLi+UD//v+qVz2ei1VDrPA=;
        b=DHecyzucWjheqKVcnfgAebmB0ZHgdfTj+jO0vYvjxtirZyq8abiFtdYTSBgI05QUy3
         F7h5b/yssGhamm4QxjjVx1Y08RmsXb0dv8VGijY2qRuwc3x5GmtNqtOkx5KAE8p6FRdV
         LmK+hluSxWUsYUrPlRBKDfse9gktZbtGs+WGnlFw/m28P21XZ1tc1rQMmspstCxWkBpj
         RJ2UAYm1NshGy/WrUotKJ0RyWt6dVyNMgQlXBg1qCPdXHWWq8Ov4qjUH2YwO6cil1jrv
         MfW5fagxzPymOtOsN1GKudLLB7cj8F626joK+d+/NEPl5paOSzvBEqBE9gvxd+HSMYB5
         s2xg==
X-Forwarded-Encrypted: i=1; AL+hErFyS/9mLcP739XR6fnKDDjp0ZNl3A0oLCbV7eGDKNVkwCNiV1N8ZyVKRxAAP7GtMULr/R6+TB7b1IqFps9pfIks@lists.infradead.org
X-Gm-Message-State: AB4q+uE0XX3axOk/Q5yKbEEdbUqdwiS3hvfL7xxXm4AW+iCxjfCs8Ngr
	PRDZPH+xs5mbq9Mt3jLZ2RDtD0DoEQpdZO9TLxDgQD2ndpT/JIqld3weu+Ug1i3BfXKFoTHzfhI
	XITXIIejht1y0GLSs//Y1pGt22hqYpoQsX+I4EgK5HqVgQZlkk1JmJb+RMt70oRmMl4uSnm2FVK
	S8ItR5wvnoSpk6kdLKvbqXC3CUiwgOTO43+wsRHja0O5ekFWq+SFxRAKg2ndTn0nmjLWN7yj4aO
	eaR3bqiZFVQ0gj2VC2ph3vCTg==
X-Gm-Gg: AZFdTZe9U1E5sz6txms1hePVukjmHZmpkHmOkF4LXNKS9XnuzQR66txYdw0yeW/lA7H
	vAM8iMl6tRkHrLGJjcWWL7ciqfn0SvkkBCfnHgzHAHHNeYZvyQ958ipY3feDaDMdIuHQoaYzHRk
	8/QFf+A84z6iZoiXSMznprz7s9IHPZwYVrnt1fs/GVMlTf+Q5lLnTOK1gcZXWAlp3UUkZDJQt0U
	yAi+UOWHekuSReHhrswHuca74mitoENp1IfL6JqZGBoH1o1HXJAKIOIVYNUz9mJnyqBOvpqU+zV
	Y3ktoXnep8sbB2H6rAauvo3dKHbjICvSSAnrRPQDVe70Mx4S3S1qN0SSyol9q93HsI57RbVGhCa
	2fxM1lVMgz8PCYBcQahBwaj0v17PtplN6sp5KnmFJSAjawf6cJgXg
X-Received: by 2002:a17:903:1aed:b0:2ef:dbee:373e with SMTP id d9443c01a7336-2f4a92125f8mr54250225ad.6.1797263664520;
        Mon, 14 Dec 2026 07:54:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4f73d793bsm391405ad.38.2026.12.14.07.54.24
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:54:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8213ca4so22589721cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797263663; x=1797868463; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYWY5PD4i+S4sI+pgm+qNYLi+UD//v+qVz2ei1VDrPA=;
        b=WO5HKnEs4Ta6j6H1z2lHT0QVhYtJww52/c+/mWBq0rb82PTKOalLUVl3C1Cqov9o1b
         s60D534wdourGrda2uU8qPUEYSHd496nMwBg3GcL6cSNBjVZrc4TfKNXxopc4UcZdzBk
         j/NtA9+w0Es78nxjij7WzojdqKdB6yhuSm91c=
X-Forwarded-Encrypted: i=1; AL+hErHBB54Iudmzaj7WviIrGvwlaknN10KPen/oy+VNSxyg8WycB+ryFq+jeBfKScF6XOEsLSBaN7/CH7CJq/vFLHdo@lists.infradead.org
X-Received: by 2002:ac8:5702:0:b0:560:29f8:d89f with SMTP id d75a77b69052e-56029f8d9ffmr20698911cf.4.1797263663279;
        Mon, 14 Dec 2026 07:54:23 -0800 (PST)
X-Received: by 2002:ac8:5702:0:b0:560:29f8:d89f with SMTP id
 d75a77b69052e-56029f8d9ffmr20698561cf.4.1797263662733; Mon, 14 Dec 2026
 07:54:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
In-Reply-To: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
From: Ray Jui <ray.jui@broadcom.com>
Date: Mon, 14 Dec 2026 08:54:09 -0700
X-Gm-Features: Aa3M54qPYE4iXgVjslAskdbTKeib-DCd91VNnscH8Ow9ZQK-Gv6nj6zGWUyyvVc
Message-ID: <CAJ8Y1dR3LbKXC8FTZDohM0QmY6hxcaAshXJkUikECAsBXTGrRg@mail.gmail.com>
Subject: Re: [PATCH] pwm: bcm-iproc: avoid 32-bit overflow when computing
 prescale factor
To: Jingyi Sun <1045704958@qq.com>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Scott Branden <scott.branden@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000003f7df406629a0e36"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_075426_277978_DA744C68 
X-CRM114-Status: GOOD (  19.07  )
X-Spam-Score: -3.7 (---)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000003f7df406629a0e36
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jingyi,

On Sat, Dec 12, 2026 at 9:11=E2=80=AFPM Jingyi Sun <1045704958@qq.com> wrot=
e:
>
> In iproc_pwmc_get_state() and iproc_pwmc_apply(), prescale is an
> unsigned long bounded by IPROC_PWM_PRESCALE_MAX (0x3f =3D 63), and
> NSEC_PER_SEC is 1000000000L.  On 32-bit ARM SoCs, multiplying
> NSEC_PER_SEC by (prescale + 1) is evaluated in 32-bit arithmetic before
> being stored in the u64 variables multi and div.
>
> For any prescale >=3D 4 (60 out of 64 valid hardware prescaler settings),
> the product exceeds UINT_MAX and wraps modulo 2^32 (e.g. prescale =3D 5
> computes 1,705,032,704 instead of 6,000,000,000), producing wrong period
> and duty cycle values in both get_state() and apply().
>
> Cast NSEC_PER_SEC to u64 before multiplying by (prescale + 1).
>
> Fixes: daa5abc41c80 ("pwm: Add support for Broadcom iProc PWM controller"=
)
> Cc: stable@vger.kernel.org
>
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  drivers/pwm/pwm-bcm-iproc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pwm/pwm-bcm-iproc.c b/drivers/pwm/pwm-bcm-iproc.c
> index dc1e792b1e08..873e577afa84 100644
> --- a/drivers/pwm/pwm-bcm-iproc.c
> +++ b/drivers/pwm/pwm-bcm-iproc.c
> @@ -97,7 +97,7 @@ static int iproc_pwmc_get_state(struct pwm_chip *chip, =
struct pwm_device *pwm,
>         prescale =3D value >> IPROC_PWM_PRESCALE_SHIFT(pwm->hwpwm);
>         prescale &=3D IPROC_PWM_PRESCALE_MAX;
>
> -       multi =3D NSEC_PER_SEC * (prescale + 1);
> +       multi =3D (u64)NSEC_PER_SEC * (prescale + 1);
>
>         value =3D readl(ip->base + IPROC_PWM_PERIOD_OFFSET(pwm->hwpwm));
>         tmp =3D (value & IPROC_PWM_PERIOD_MAX) * multi;
> @@ -133,7 +133,7 @@ static int iproc_pwmc_apply(struct pwm_chip *chip, st=
ruct pwm_device *pwm,
>         while (1) {
>                 u64 value, div;
>
> -               div =3D NSEC_PER_SEC * (prescale + 1);
> +               div =3D (u64)NSEC_PER_SEC * (prescale + 1);
>                 value =3D rate * state->period;
>                 period =3D div64_u64(value, div);
>                 value =3D rate * state->duty_cycle;
> --
> 2.43.0
>

This change looks good to me. Thanks.

Acked-by: Ray Jui <ray.jui@broadcom.com>

--0000000000003f7df406629a0e36
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
Kea1UXiDNimY9XcISXAUrVauS3TPqfSofCP4tOVkOfR2zFsciCJ7DPbmanfMXAR2cY6kCgkZCqxY
9Szy6beT2XZUSE9/jFymRSjXZNnLqAe30YCaVeVQUqW9X3NqlPdzO9Ce8AqKdgBlVt4isO6s3zJ5
djaWSUM3zrweXgaVpSRF3iBUxK45Nb0qOkvz0hrBYM2r+iLWR2YbF+Z7W7lw2QMvkbeT1gXn+4pC
K8f1aWKsB9e6Id7uBOkCAwEAAaOCAdgwggHUMA4GA1UdDwEB/wQEAwIFoDAMBgNVHRMBAf8EAjAA
MIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5nbG9iYWxzaWdu
LmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYtaHR0cDovL29j
c3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFwwCQYHZ4EMAQUD
AzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5n
bG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRwOi8vY3JsLmds
b2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwHwYDVR0RBBgwFoEUcmF5Lmp1aUBi
cm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt
26AjhRiwoJIwHQYDVR0OBBYEFLfOZFpVhKW7s+LOyKdJX5PQH0f8MA0GCSqGSIb3DQEBCwUAA4IC
AQB5Y3tHNG503cqE6g1lZJG3Z1SbuQD8ZXUbYqDNZCnUAd/+zUCraK7TYIOI83X+oof/CscTxVhf
5mazzhESPjHYlC3TLkkxDHQZi06GwKbI00651REpC78vd9dOdZnKnGjpFeDiwJKNxdarSaYiZi/t
6cZD3FIvDaJwYIQ+8HvZOm7FBicC41sMoaxGWZ/tdC6yRoLFckWRvhq0e7wyaBOH2ae8l30V6NXB
RtJd4XemoNk74ybCcGMro0zyBCzQhREo2slK5r/uflroC607XCCIGjLuB6TptSxV97L/9/QSrE2U
4JteFGVwRBJw1s7k8ICf4s22debUZ+OlB0mXjI+8EUDt6vdMeregn5ilQQSsDmBMnz2GzHfV30tb
X92uoE5xui1g4Q3BWkUVwd9wVHaganr3rzc+lQDnQq5cddu1supu3SWp5FqKq36rtf3RX/3zHZ0C
P2pCAlilDHYH2NRF8CYb+gqFySS/PUxwPmFWuD897Hewokex+ux0oZscsuRe0IttCbYfjl/+tSA0
a6Rd+AmkiyASFgEHsLGl6q2OTPYU1PikjUe5RXTp0UC7bdPQXzxaORlh/KWilnz/kV2XblDdybuc
Qz3eVIGvTANnIqPpz94oImrgHX48hMGiH5gGNznLwDBoQl4ZSfvlSi01TcUsYlHJD3LRZWbsh4VG
PDGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2JhbFNpZ24gbnYtc2Ex
KDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDCsjlIbQJoxUU3h/cTAN
BglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgF9Z8YD4WydxEZRqqPkZMQRa878VbnEJe
LdwSJL5a0BAwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjYxMjE0
MTU1NDIzWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgBZQMEARYwCwYJYIZI
AWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEwDQYJKoZIhvcNAQEB
BQAEggEAqdXeR/eW9QNAl1i01fbLhz37AL5Xb+SSA1tBeDeZoUZYEMy/Alx9XA0mnqE6KvP6xU6U
brYsDB0/F4PgmZTd3BQ0VWjwaGAGQW27OyVw/q983Y1NOTAa69/x2phwbsrmq2f/oNwVFKzK4Eik
LycFx+NPZ7g+/SSnucHDzkZsRtRJCQhwK4P38waacMsH9W6fvwVm1wqry/uFCGsCoUnGxNsiKT6t
lDbVqdHKnu8pZNSAjxXgVWoMZFiaLbz3JxJs0YW/ztrYeNd9e8iUVRRVFCIMkqfpg+pszKiydxVB
e+5vvluAa2MjOEOSq3hnYkyGYhR9PbqavfpYRM6s9V9Y6g==
--0000000000003f7df406629a0e36--

