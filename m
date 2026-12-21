Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E707B606A688
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gBZgJ5Ts;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWQ+jmSe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TxC2+fFbmLMzDvDBN6twyfsKwgvlrB1o4khg8s14aeY=; b=gBZgJ5Ts8sc0ir
	IkMZBDEDZzN1YpRjVvY37MHsytvqhQeueXNNtXHUiqGwtGlw/pIvrf9iG4iTFSljZ44b08L5R6FRz
	FonJ/NazLlYJ/Qy6XhLE34Z9BtInI7xnixEKgD8pJ80riIpgm6bdxCqshoS3r1FY/+THcJe7WPsuC
	X7cAyLt1nihQcduKi30Zd+jDD5/EuZQjgEok2jbzQFOcQeqeDPcYFXDnYoU3lSStdn0wEBwTze6aa
	xzD0nqVCf5uQMuhDusuGA1uklOHRpl8dNKp3aAXrWHVwaw7jQtwd5kQIBQ6Exvp5XiU+fV4c+BrVB
	fqSCozwFRrl7dXg52/5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhgV-00000008sVp-1msb;
	Mon, 21 Dec 2026 18:00:31 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhgQ-00000008sUQ-2rE8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:00:30 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c566cf8359cso11340466b.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 10:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876024; cv=none;
        d=google.com; s=arc-20260327;
        b=XNPURDrLYnuxR+J73kdekFynKasuzncknHb740HQmS5Cfg3YL/X301VXz1ldXe8Has
         7Y0weAZdXvU6WQzwXRQxfVRT8h60XH35Xc6SRgXffQkd912sbWoX9CyFjl5oPHC00piJ
         wPci3MZMFH70ILYJCoO75WghwxXjU6TGg+d+ZN0A0ZMXHplUzWzgMSKuRYcKKJGm1+/b
         jFF6aGLmaV5vhltYKAwgLROsjuL/i2eHKbCbh20lAmssRbUXq0mTSrPaZHswCzyyl/ae
         9Pby8+SHs1fXjuVNPPszHLPExwiMgI0p9gS628bEpdtTbYIoG3S/VzE2XhXtw44TkKkz
         Fj5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TxC2+fFbmLMzDvDBN6twyfsKwgvlrB1o4khg8s14aeY=;
        fh=49IlOkFhpVcK7V/5MihnrR2EjavMsqv5QhVR2bND0UI=;
        b=MGlU2hZutUXshFXikr97u/sJrCDscbDjD+sdM6iZs57JYPHGqlPKqoLV0uXV6mFbrT
         r/FthZlVQLDbcBg6ecg+FIGl7RrZ1SMvUAvFyK+l2hNJH4SBs8njwZZ1EyTxhqRVMxab
         /cQAzyM5iaIZytOqyt74gtmfFBXUXZUkqpL7rHFnutzzLzDFWlMIVicM5w3QMkCUuzu2
         FKBYWuGQ9D8nGqEMsm1azo7cAfj5JKo0IlHeTs0gO4mgCbDBylDnRYcTjHnjovTKNIN2
         aQHbmyX9xBpd7ys2AQShGi0avj3m6BUdDdkOzhzp0GJVHILKS4BWu9R+d6Bb8XVGYdCS
         sRhg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876024; x=1798480824; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TxC2+fFbmLMzDvDBN6twyfsKwgvlrB1o4khg8s14aeY=;
        b=SWQ+jmSemFLvSSVaXgkql1+fi4FORUtWUzjqcUvnrf5P0kLr8RhFKmySiLCQmD1biu
         KSIPG8v906wNk1o7MgMHVAcDseRJusbPiZ2O9yW+kLwyt0cdEkFNLbhTF4l2mujESPY8
         5SoQM2wz7H6Hnw+gNH55zJk3LpVI+kXpj7HYS9sgT5SC3MQzT805pBcxU9TE4QtJMQO1
         XMt2rHXH3JEPMjkvQ3SHCQd/cdXZ2dltbaNFR5pMeLB7NctN5aLWb3u+tm/oaRcDZMRS
         ycIOP/tMukx2VV7LK8TSDNKmhfMSlaHoNfg/4kgDSdh1tB0febZQRc7Ilh2tdOmp9EKX
         D5sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876024; x=1798480824;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TxC2+fFbmLMzDvDBN6twyfsKwgvlrB1o4khg8s14aeY=;
        b=irBQzeWywtGcwwrzIA6JYj7B/TJY4O6pJEXsp23VFi6sTC6EeA/83boD0pRyR8EO8X
         YdG74vsWyFL5D0F2Laozae1HhtRnjihO5pQml0EvCd5eqdNMHvjo8nSc2YcQd6hVRB8i
         AaK0oTQ5fmsgpA3duspvaXdjC4bG66JxqYtymCvR6XEtT7l315dTvlcdaJEAxCG/uxtb
         NXUlpo0O/PbQYs/Rt87d6GurPnx6EcYLMqFyW6Zla4xsQUjLgSlCAmy/G88kZOWp7jjn
         FicrCwYig6rLJkMRzkapC+OjmvoCqswG390PMv2RQnp7v9wMMk9xXCj5ozIzJVgcCtkE
         HsQg==
X-Forwarded-Encrypted: i=1; AL+hErEwKN2cC2Vhba4SD8Ze7Ti5G8vjZ/t7vF3C9CGGsviU3uPLNN1XIDSBccwvDLci9ySXFPwqQ2G5kHnvaam9kgxm@lists.infradead.org
X-Gm-Message-State: AB4q+uGkrxYHlopQlccUi03zh7MoTVTAR8VgIf4fGBqNvVIq4Vs/xc0A
	4fEjDPpD8Lhj8C1Qw0A2JTzquXWCh9ub1AyBYVQmJQetRsouAV2QnxnZPB52DdkK/YyfJ2YbvGZ
	sfRgFSsBFngVNBEmFFw2ANHrU4hXzImQGJGlf
X-Gm-Gg: AZFdTZegDbdYhqlqpEopWIuxTeUhDwQwXqfChK/yMGFXZ6R6aPqQX4OCFCO2LTigmUd
	NbQ8erWgcqIiIoyMz+KuNUpeGfMaPbsJ8juysbGHTmIcbvByda8uPDsk/FcnDbeFkF05f7E/j4B
	W95QrbQQOWjyyLHJ7L4IpV2s82Du89KcAipU6IlFVT8gq5jhIkMQuhSvYytsKcHpJYifsUPoHD6
	VKiuQBmDVte5manbOlJ+RDVMTkBDU/mugYbPp2sK8qGBDarPQdWuL7eP8FmveD5QCSyA9xRwULz
	mWRmfnBC+5XSpe9IMT1Ipwek02/LBckHv2SJvisjNZUkzKlD1rLnecFGiKwckUdNp9/K1kNC6BV
	Lfafnz4sd+6xyOxpp7cPIc5D1HrvftElW85zOQcuMCFy0sGWAUxVBq8I7c891fzPKFQYIZJydq/
	wPQviJOgAJkgTlolmJrXcOP3XeUBkhmAwE45ho
X-Received: by 2002:a17:907:f815:b0:c52:56c8:5245 with SMTP id
 a640c23a62f3a-c599c70c196mr460628366b.34.1797876023623; Mon, 21 Dec 2026
 10:00:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com> <764917b01705fbc4ae8814068c06a598bcd13fb9.1797606280.git.u.kleine-koenig@baylibre.com>
In-Reply-To: <764917b01705fbc4ae8814068c06a598bcd13fb9.1797606280.git.u.kleine-koenig@baylibre.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Mon, 21 Dec 2026 19:00:12 +0100
X-Gm-Features: Aa3M54oPNIvx7CDTUNS5V3qF0T_P3lybP0CLadT_7_9kHgkrOpwuEI6fzpJilbU
Message-ID: <CAAOJLPES3SFxjUHSU47NjPE333BGyECFW2eqpgn4_YNRk188gg@mail.gmail.com>
Subject: Re: [PATCH 16/20] hwmon: (raspberrypi-pmic) Use designated
 initializer for platform_device_id array
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_100026_730392_C83F0DBD 
X-CRM114-Status: GOOD (  15.92  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 16:29, Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> Named initializers are easier to read and more robust to changes of the
> struct definition.
>
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

 Reviewed-by: Sander Speetjens <sander.speetjens@gmail.com>

> ---
>  drivers/hwmon/raspberrypi-pmic-hwmon.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/hwmon/raspberrypi-pmic-hwmon.c b/drivers/hwmon/raspb=
errypi-pmic-hwmon.c
> index dd9ab7a7e74e..d0304d6fbcb0 100644
> --- a/drivers/hwmon/raspberrypi-pmic-hwmon.c
> +++ b/drivers/hwmon/raspberrypi-pmic-hwmon.c
> @@ -279,7 +279,7 @@ static int rpi_pmic_probe(struct platform_device *pde=
v)
>  }
>
>  static const struct platform_device_id rpi_pmic_id[] =3D {
> -       { "raspberrypi-pmic-hwmon", },
> +       { .name =3D "raspberrypi-pmic-hwmon" },
>         { }
>  };
>  MODULE_DEVICE_TABLE(platform, rpi_pmic_id);
> --
> 2.53.0

