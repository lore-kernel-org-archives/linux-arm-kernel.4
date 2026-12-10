Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8EC606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ehi4KcP;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KAj/2t9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=; b=4ehi4KcPL+rWJo
	4VNCsGYilXa1GA3WIxHG6iyTzjNWOIDPt3juM1cnQt0qWICcFywdEFrB8CtowROA04EvfezQIOo2U
	A+PYe6iodfm1eKv8O2mPDGLo3OpV1XZT4u46giA6g9F7MPs4ySmAiyDYNP+G9XyRW0PH1c0lK6HM2
	dAgsWtze+xkYLGxyzSUSKcgKOiIG0xNJHNtg8BSNXEQzV3dNXg+rlrnTbGT7YSqacxSh2SqlrtXsP
	xgQq5YkH9jbWmUq8UZNytJa54yB8FDX/z+k+7S5p6b99P3b2RkmvCgcC3IfqqujAma9kxIMYiEET7
	8QEd6zv5HvfcrRYGileQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbetx-0000000FR3C-2G09;
	Thu, 10 Dec 2026 14:13:41 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbetv-0000000FR2a-0KLk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:13:40 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so4989505e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796912016; x=1797516816; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :references:cc:to:content-language:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=;
        b=KAj/2t9BpwjHlZdjcXqGgsAnttYrYoyX15OpWqsC2o1gnszwCUcbQXZprGC2Tmfmn0
         Z5gFttwjboKR2rTOuCi+SFf9jmMCLCNtF+ZLPsQnKgowqgQTNWwzeMgPxAQJiRKjpiPM
         zDEd6V+kKycBbEKp3tjO9AkE9yxOMol3bCPXQU8yR4N9f4cILv17toG3IRivE1a0fZeu
         u4kTsLSDQghkpf6U+u41vUyLDKoAxnSDzUd+vBZ5zaFP8X9RM4oIiZ2fRvP2BXziRmKP
         DgZmuzUFPyMCSxMIjcQlvJ2VW1Gnc7oRoLXFJs8wAMoj9g0kIo/DR5K/Zj5MFmJ0WOXw
         +C5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912016; x=1797516816;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :references:cc:to:content-language:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=;
        b=mXOqr+02PmjkHBqHt0AFEHXN1i47wEMznECEg1Izf45OIopWIAETnOO3bc+zDTPsO+
         o6ut8oC/+UriMyHjRxYvqvm2N442n1MXwmo44zyQtAWffgU05xAFGBA0Rds4PFr0eDS8
         Vkqe2kz6dp6NvVUamJeLk0BPyr3K7r4ibr2NmJAPIMFXIq8DmKOIxsgLtjDGMR7EdZxQ
         eLHMrFzVcArJkHepq99o/PP2Af4OzRatMkEY/uzVAzZRRdmpCD+dtXS3b7iCRwGWO+gY
         lymt0JMq5IEmico1GOraUnDUGP3m8TnrPdssL4YNkCixCYYe8Xwx+dpAeMqPr/s8QZu9
         Bbdw==
X-Forwarded-Encrypted: i=1; AL+hErGQ1W6qG8ecZV8lswaXfRYOGGUFkPMK/qcfZFQNQTH9WdfwT1zstGOANJuxBoF+tf8UdTyZVPaliIPhD08njkiJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+rRue7dJ2DzXcNRQanxwndMAMUgLtgH43bJQiGrIgWSOZPv+Ky
	AxMxPngd0QUje0ddo/aqHWKFGMo8qCEbhLMSKlT2wH7GlN5ceOFCSq23rkdR/Vpi4P8=
X-Gm-Gg: AZFdTZf5hyGBj6s5BT+G7GyCxkizC1NBx4Ap8ww4NFrcpVPmpDG/nac2IG8kndnkWmj
	DtqVrp0nx7u5DzFsQzcNhZbAbyBi5SlqWCVIxYS8Rj+NajDeebXcKBZBTwEkF5XFo9T8kfaaIsr
	GjXe5+O22iATsGgEr7YaROhhRC4RVTfOzw1tGQicz6l+GgJP1ISTP65zjul/8TA8FcvUztn09/L
	C+LLveest4NeA8lhk7Ffu+ahEiyteAoZIQ+ImbIwnrZl3IxyzvFreFlYdV5kDkewD17QMQE4c6V
	VuzoBZ1lsLFDgw1KFzMfmV9tbG5bNVWl4qwwcMnAePGHUBdow6uZ0bb518g1aI4oRE63MWv+X9t
	OdGydbWjwzKEw3DnfW7VDIlU/NOIC3W9rRPSnK85OA626z3PuTHRJrE6rPAVdIq39vT6r5c5bvb
	tF6SlAQkz0iUh3nOevC6bXFbFq2JjYqFYFJjjzcmk35V/gKzv9kK74Fi7M/NogQyL8M4QqSq851
	I0I1hOYTfXcIApqF7hGfQywPreD+jVY0Dbf9ZxPSi0Gou0J5v6KSqQKI1Hu2/xOPqs6nKFiTSli
	dBaCPSOKBKzZTeil9Sl9/LQpogKcex2VDr7qqLjlC7iuVXZ48Qrv3h5nKTxkWtVMIYJxMBJGJ2u
	fx5T3Yp58sIsQloIH/cxdH2c=
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr112024155e9.14.1796912016362;
        Thu, 10 Dec 2026 06:13:36 -0800 (PST)
Received: from [192.168.1.147] (48.85-85-171.dynamic.clientes.euskaltel.es. [85.85.171.48])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4c3b95sm64974435e9.10.2026.12.10.06.13.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:13:35 -0800 (PST)
Message-ID: <196c9496-2af3-4f08-a53a-536136b3a843@suse.com>
Date: Thu, 10 Dec 2026 15:13:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rtc: s32g: switch to devm_device_init_wakeup
Content-Language: en-US
To: Ciprian Costea <ciprianmarian.costea@oss.nxp.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: NXP S32 Linux Team <s32@nxp.com>, linux-arm-kernel@lists.infradead.org,
 linux-rtc@vger.kernel.org, imx@lists.linux.dev,
 Enric Balletbo <eballetb@redhat.com>
References: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
From: "Matthias Brugger (SUSE)" <mbrugger@suse.com>
Autocrypt: addr=mbrugger@suse.com; keydata=
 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
 PVrr2NoUqi/bxI8fFQJD1jVj8K0=
In-Reply-To: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_061339_149590_D7BD724B 
X-CRM114-Status: GOOD (  15.21  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 11:30 AM, Ciprian Costea wrote:
> From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
> 
> Switch to devres managed version devm_device_init_wakeup() to avoid a
> possible memory leak as wakeup is never disabled.
> 
> Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

Reviewed-by: Matthias Brugger <mbrugger@suse.com>

> ---
>   drivers/rtc/rtc-s32g.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/rtc/rtc-s32g.c b/drivers/rtc/rtc-s32g.c
> index a8a67d496eae..6c6cc04dc019 100644
> --- a/drivers/rtc/rtc-s32g.c
> +++ b/drivers/rtc/rtc-s32g.c
> @@ -284,7 +284,9 @@ static int s32g_rtc_probe(struct platform_device *pdev)
>   	if (IS_ERR(priv->rtc_base))
>   		return PTR_ERR(priv->rtc_base);
>   
> -	device_init_wakeup(dev, true);
> +	ret = devm_device_init_wakeup(dev);
> +	if (ret)
> +		return ret;
>   
>   	ret = rtc_clk_dts_setup(priv, dev);
>   	if (ret)


