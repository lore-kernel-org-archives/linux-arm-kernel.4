Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EE8606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ivF9EUBi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9BYVEkd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=viEgZcXaRsC7SDKlfzxPQjCqHj30r4od4ysMtLEa6yA=; b=ivF9EUBicldVYNe1eRHmgK/DKV
	X9KTqKDds9IEzgQKGzgtMgHEWsPsgWnuUEaLJfGTZs4UwuUorq/UtYffUFVHTjtpd3haqEydOLLin
	efFnH7Mjf2ECR/JS1dVNSUmnQYYrMh7igjBa9+FoEjgZaWJJIcQHGMO7+v+3sRpX/93LWwzRX4MEo
	bq99KqJ3dWfsWIhQi8Nxnn87R7QIDAm9A6wio2xif7v24RRcLIj1LV6SFYmqiEMcV/QxVc1b7duzn
	Vj0BOcT9Vylr4UYhLecjocymgC6uM2yiWEx6kpx+R4R0lMAAvTTrBxRrIBIEwCf6JvXtTil6VC87w
	IpLRLZlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYG7b-00000006h2r-0N78;
	Tue, 01 Dec 2026 05:09:43 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYG7W-00000006gz3-42GS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:09:41 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso80018705e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796101777; x=1796706577; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=viEgZcXaRsC7SDKlfzxPQjCqHj30r4od4ysMtLEa6yA=;
        b=f9BYVEkdE0y+BDUInH7q/Grqxulvqxlg+OqijoUeHDkpKu/e3vA5OcrdkTZE5cAX2D
         UQ0JIb4icLBX8S81IPVBr+IgUO3J0Vdw08xJRmAoLb6yRv6VkmsbIi4irkwh4dsLOWcp
         vyXRVvcmeJUsyCDX1fVkzwF+Pokdid7xjBFyFu979NEVarCdRRIDsZ8/T9nJa06GBdty
         ITfSYZui8k0mluRwxHqQXWX6dwXU/AKBz2cfTr1AdDFYy266DgthtbShPR1s+PLaFIG8
         VN7a0w+feOluDwhA+d/fCCfY7gDY7TwwznTZDWXUZIEdgtajT7/sWSYdYbymXmL9g8se
         PdTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796101777; x=1796706577;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viEgZcXaRsC7SDKlfzxPQjCqHj30r4od4ysMtLEa6yA=;
        b=1PA9Nn0Y5AfdnUe+XggaJY6Gg1eSPhRVVUc2xq9j4AnvDTpw4BIy4WnpNgwgYyFE+N
         XjyqUrN/gDPAFejFpxv/4m8mBstRoGIUbBDQqALQino2xZemAHeULLjhIqHIv7zvyMIx
         PsXLqXvMnCEjD2mkDofYfBlGYFyAgS5AMOTzAHD4ayhWGKeIWYts58hPoFwWVe0uoMld
         z9wut3gOJFvrype66ZaL6cY7iCaBduKYjWr3W3qiiZ0a2L3LGHG+KMMpELTsqVDRQ6Re
         ky9DcixGP8/saP/+BG5xZ8N/b6cAhzuOkH41/6z7i2ri3CC/Mp0p3BnSOc2p+x32ZoPD
         dFiA==
X-Forwarded-Encrypted: i=1; AL+hErGHus5LRkqEfj6SQaBG6kgQK7wMa31FOoaxMhyC5YWhpLhCD/xLc3eRDNUNtwToC2cqZUgR78OOSPK/TJn/I1Nn@lists.infradead.org
X-Gm-Message-State: APuU4Z8meMHr2pv5knFot6mn2DL5FlxIvbHIAAAl8tF/2jyI9uUo5Jl8
	iv/X5cjm4JTzxB/H09dB1pKGxzNAXCyxy7MgOAu8yFCxnkhR0N6/nG9q
X-Gm-Gg: AZFdTZf+zONEv4LGSRj6YLHAV8BoUkYNQied2l3LZl8V9x1HYxDNK6rXAcpMJlnOOSi
	UJsO0td1F6tB17+6bQaT3pril28ARts6twgRIw+BAgTmhNlxWkyKSRUe5gqeF8DCOtbhWA8VZnk
	MuWDCTIoc4jzZI7h2SBEfSp8GZTv6z5PL1RhP38+EkaiX6kTHjwJEfpBD/iedp0PP0Ym7sVU+sE
	6J0eg/hUhixjGPLQSzUWEieKfkcIjiNgOc6wSIbPBiEHfJQInvy8fnUeRJklWXj8zlEUINm5DwG
	Rek9+WcZkJWnsfJ/4tJpLrCJjB5JWkaDLJUrekfw85iQKFBcjADe5p1k6qGd1zSjkwgc8+iJLQw
	db1OP+S8Y0/ZcKxYxzUEFoU62gFQzOQeN2rsW1Z6zp4JD3fFE+7CoDTEYGpKOGC1FiR6yOzkmGc
	ljN0yMXmPBS7s1tPEVPkwHHcZNrP+hcmEXfkFOUsYTz91hrGz+vwe9JKUfCdyUK0kynK1aYm9gc
	lsGDtQCx6JMK9TYesZ+CPwEDzloCMmcQ7ZL59xlEzviYQmAgi/dxl6CMoT5CnyzEolweGMG/URz
	J6M/6rfRSB4sNpRwy0cQa48GLBdLQ+7mJ99omAsoXVxwiqX6lRFKVuFTBzjVEY2tUVZQnCUMwgI
	r3d5XraNC/o/GWPMRUbkTP25Gm3MmvRCq0MLA9LN2pIu2i8sOXzx6Ek2UXEasduDnOKlUHcsJ4S
	Jo7TFXDdOzYNpw48v6LLXX2qUH6wJkuckNO3khdPkyovj1dhk3/vL9ukNB6PB4TFgTiEB0yXtVe
	M+1znoLmXULHw+bjjrZoAj6gYML1VMDz+vmEPb0MeuzbmUUDjZT/ch6ZEdRz2Hq
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bb8881b52dmr654243365e9.23.1796101776843;
        Mon, 30 Nov 2026 21:09:36 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1547481935e9.14.2026.11.30.21.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:09:36 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>,
 Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <u.kleine-koenig@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] drm/sun4i: Don't include <linux/mod_devicetable.h>
Date: Tue, 01 Dec 2026 06:09:35 +0100
Message-ID: <WMLtCK3qTbqqTj2rfLl4QQ@gmail.com>
In-Reply-To: <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
References: <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_210939_015507_4BF299AF 
X-CRM114-Status: GOOD (  14.88  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne ponedeljek, 30. november 2026 ob 22:24:29 Srednjeevropski standardni =
=C4=8Das je Uwe Kleine-K=C3=B6nig napisal(a):
> <linux/mod_devicetable.h> provides many *_device_id structs, the sun4i
> drm driver only uses struct of_device_id. (See
>=20
> 	git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_i=
d|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_=
device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_=
device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_=
id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device=
_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf=
_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_de=
vice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_d=
evice_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_servi=
ce_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vch=
iq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_=
id|zorro_device_id|cpu_feature)\>" drivers/gpu/drm/sun4i/
>=20
> .)
>=20
> So only include <linux/device-id/of.h> which is enough to provide
> struct of_device_id and doesn't introduce all the other structs and thus
> reduces the build dependencies.
>=20
> With the goal to remove <linux/mod_devicetable.h> this brings us one
> step further.
>=20
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_frontend.h | 2 +-
>  drivers/gpu/drm/sun4i/sun4i_tcon.h     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.h b/drivers/gpu/drm/sun=
4i/sun4i_frontend.h
> index 61c24088772c..760590f67862 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_frontend.h
> +++ b/drivers/gpu/drm/sun4i/sun4i_frontend.h
> @@ -8,7 +8,7 @@
>  #define _SUN4I_FRONTEND_H_
> =20
>  #include <linux/list.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/of.h>
> =20
>  #define SUN4I_FRONTEND_EN_REG			0x000
>  #define SUN4I_FRONTEND_EN_EN				BIT(0)
> diff --git a/drivers/gpu/drm/sun4i/sun4i_tcon.h b/drivers/gpu/drm/sun4i/s=
un4i_tcon.h
> index fa23aa23fe4a..ee2c9927a941 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_tcon.h
> +++ b/drivers/gpu/drm/sun4i/sun4i_tcon.h
> @@ -14,7 +14,7 @@
> =20
>  #include <linux/kernel.h>
>  #include <linux/list.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/of.h>
>  #include <linux/reset.h>
> =20
>  #define SUN4I_TCON_GCTL_REG			0x0
>=20
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
>=20





