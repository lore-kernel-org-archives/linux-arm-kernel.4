Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9C3606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJXRj8Bl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=N6PrBDX8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=; b=BJXRj8BlWMg1kRLdNejK5fChxb
	w3Juq4uDvdyO+8ET2MHVzHkVnVw3vdF9Mm+SNCapwSYQPgWfeepAcS6EFgoYPjGOumbvNb6PTwcuI
	55J6Twn++zSHLnuH9r4VnPbGfGUhsZPf8kI214KRoUIBV3vHVUVfD5A3gd6ccMX7D6h8jLdBkCZ6c
	3gr8czrcROUvEGJLifYBZskPMxX8vu2jmHKE+08nyUsn8EJwcBRoWXYxSdxmTDHKg/UwzkiPdmZCz
	MYoq09Q9RRrK1+Ojiij5gc79Tt+pKZZXuwVRk8ApRa57oA7JQklb+eqaiit5+FKlEB0PxT+8Yrzm1
	A92IDQiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1KD-00000006er1-1Cle;
	Mon, 14 Dec 2026 08:22:25 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1KA-00000006eqM-45Ya
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:22:24 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a358881793so1800279f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236541; x=1797841341; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
        b=N6PrBDX8lx07L5XNxiOdechCkG1qEcRqIlybctA+CFXLK/eRawLEaec+CxWyRMzkkG
         SauxyWB8MB0iFHHRFzzp/4GB1lEvuajGL/ULAsHcijDm9PzzMqORo8pROXZUF9HjkzCi
         q+6K0cBQoixPZtAqHUAP3sWMOrV00rKuO/LCiKQUHor4/qDATaoD1/9iYVXeeZ6ABrOS
         1kRVxk/OtZocstPVNXRkAfRa6mOZTaOdiqdWcY8m9BRTNdziRii1ur5w391QSxc4OqVi
         HBFruO53Cdz0e8zcdYeEVi19e1KQ8+L9/Hjn4kV5CXW0YTFG+4myLkwBl2tSXCOs6RcP
         qIqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236541; x=1797841341;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
        b=DcL6TlNHqzqMsNHrm8oYxtIxX139p13uUIAkGEn4i0iNA9ef4ajKZUmk00p5nxExfm
         QP4v9DwRmnVaiQESc0ORcM2Tp706CuxBtsi6P0DuI98Uhveva47uUdCiH6rRvItrwK24
         SS5d0/e/Eks5hvjwXXMqnjRkegH71N4LLHCLhIgettbdzMhfQFyMxeBu2cnMI9wiAWh5
         VbD6xhEOA/AGW6EurglyOtCUzwTwCnC0aj9inHFNXhkdusdgF7IPdPskqK+N+6SagxwP
         GB6Lry5PWS//GlkhUlFz4T0rF3zgZfzbuWPUcG/u2rC+63BCeDO4vCAfknFvMfGtT5hh
         8Dqw==
X-Forwarded-Encrypted: i=1; AL+hErFBKeiCF/Nyn+7616uz1ztHDgo/4LC37mV5R0NU9zqzIr3s610+JLcBcsYKgRQhrjLvWfiO6EaT6vDMfFILJGTd@lists.infradead.org
X-Gm-Message-State: AB4q+uFbwD8pWqO7HcDT+e2XwwaNOQ3CQQDRGHn78K6lfDoCU4KIexuW
	XD0Jp8OOK8Ilwzm1CMEDUUCEbeiVYTvbuXnTaGwBJHgOlvZ4yHWf8fQelUnMwni9x+U=
X-Gm-Gg: AZFdTZcFUZihuPC7veCTWyHIGO1oP/g4ubJZ1lLjNMJ33gDFCBPUrGlBccdlDQMAJtk
	YV3I/1s0k0340CXkLb/d1tD25JOGy1gN/PVYPJN83/7XvL91aiejTvYSvaYULeO3zVYv16QnI/i
	4Mnc02HEZwmG4RD3yMUkOCfYfINvAOBJSy8MUD5Yplg/d4PUEftnENmSpTQOPStXwNwD1qYyksL
	iGJ/hCfJX/RQRLOM4FXsTqTVXyV70LwNuNSglMWbrk42dN1U7TAqmIDEGAQdLMvuv912F2FGhxi
	z7KRKUg5qQbGUR77wZvzogg1MJYU4LBjGLwtQcsso+jE8WbGAsS71I93/VQnDa6/n3aiFRfuw6P
	5tTVosjKW17CmQlpL0Q+H9oNojzVQgWeQlGb6bRtdlie5WXSIlDYPlzmAkuVH7KmKMJ2q0Oj/2C
	epeu5pEn/Ga9/oOQRuwDyZEgBlNFXpShjWCB6iS6J7HbtRiyRiyGFI2xl06FKGkWu447N7tb/Li
	Mjqv1HuoWPD3DFTe9nI863kB/OvkvU4hl8s+iC5GVtaRVJN+h4+TOeEJ17oJqFNDPMiI2qHQfq5
	eWnzsaQVLKiSVN3Oq/Sdq2U76lVpwAuVgHwwU1G+Edt4doV+wDOARQOgvvEIBPXMbhRVE9WhVo4
	khTwzawwdF5ChERF6erWKnvz4s0LAMfa/guLIEA==
X-Received: by 2002:adf:e19e:0:b0:491:3fdd:af42 with SMTP id ffacd0b85a97d-4e4e57720b7mr10239268f8f.37.1797236540904;
        Mon, 14 Dec 2026 00:22:20 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm7866159f8f.13.2026.12.14.00.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:22:20 -0800 (PST)
Date: Mon, 14 Dec 2026 09:22:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
Message-ID: <ax-m6-23pnLpF2uR@monoceros>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
 <20261211171601.2032235-3-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xhb6qjr3svpxziri"
Content-Disposition: inline
In-Reply-To: <20261211171601.2032235-3-angelo.compagnucci@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002223_026598_F736A4E1 
X-CRM114-Status: GOOD (  10.50  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--xhb6qjr3svpxziri
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 06:16:01PM +0100, Angelo Compagnucci wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/platform_device.h>.
<linux/mod_devicetable.h> already gives you of_device_id without pulling
in several more *_device_id, so just drop <linux/mod_devicetable.h>.

Thanks
Uwe

--xhb6qjr3svpxziri
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfpzcACgkQj4D7WH0S
/k4rDwgAsGCOJJQS63ue84OnPqLqwmgjowKKsWCdMYx2iRQ50UGjVDFVyv0L97yU
rQdlhHLufYIX4tfuKvLcI71EPRqPQA05PtgSJaIrCoqAhOUzGYjvTCDWzWYw0rdN
3AoTgsWT6Ent5df4WeGEa0aMF46ouVFRbFYDi0kxnc8l4xxZ9iqfgZ1BVM9OpnDc
FXIpWU7spbvhmNknGBPyx0zeelABt21wrDza0t4iqyZ0DDMV132oijXYODlbe9b8
yzM0Aw5dJfoiwk8QrekezTxGYdeWovnvb+C0Px0QHhHRoFxRHdaxtBOOAUIk1s3w
wHzCYcikoywI1OQh51Gr1AVvrE0smA==
=0mrq
-----END PGP SIGNATURE-----

--xhb6qjr3svpxziri--

