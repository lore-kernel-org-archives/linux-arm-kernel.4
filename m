Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06768606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 05:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p2AMiE2V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbCYQFzm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=; b=p2AMiE2VWsjlVEOFdnCXZZbR0/
	uC+zrZ05b35u9Hw7+qeIwzV04oW1tosrvyOVGMGXmiuZNBRTkopXduQTsGceWgH9HP3h4q8XQzxwe
	gI0dRtZ6ASjoxUBoqypBK0Fwn0htDVfmgMJH5ZrsWtt4eZUf/oaeBPpXd1MOOnCHXrlBEhWEEWHb6
	iiW9vBIZGCEefcyI/ZNN4HdbJmH8JPL4WYGHYK7o7TszLpZzeUZubrKT4aWnezg7CJEUYgFNPBw5f
	kd0RFcRbhkJj8/ypooj28iOrGqwN8FtdJKITOAynLzcdzK7Ddb+sbmdyB08A7P6yt4NXyBHltE/x5
	YnhE4JmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPeL-00000003Qfg-1DVg;
	Tue, 29 Dec 2026 05:21:29 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPeJ-00000003QfA-0AaW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 05:21:28 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f5a104417eso47599405ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 21:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798521686; cv=none;
        d=google.com; s=arc-20260327;
        b=BpybLOd2mMdtpYcLY2nufRe5PKpkKaspDRW2sqdW3bVlM8jyX4/uRUm+fpA0s2r2Ol
         sDl6V2tQcjePSOTricDgAWMKvhfRo7j/Pf00UrH/RIwu3ccTxd0HsFkhdsPRPB2bkOH2
         H11/j/NngKjY4ojF+LAMn7COG/RKkXycFSmKBGOzdgmifdHahVpe0kFo0X8Zisiry67R
         dKMJXJKLMjYCARRKzbmkQxJAwoHdmWFdhCNvjmZuHsGxCazoVrKE5dT1k7zAX32Ylu/u
         6hL7Ud6FaoerjFQGblRCE0Dr7U9BbSb1u3wkTtRfXcujpWE9Mtu9M0ZbwVndWrju5lax
         KDmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        fh=NaUv41rC7I4z9wPl39WH2/wSGHvZ8uXVbgTcZMUx0BM=;
        b=jHBHme0fBYYq1sj/e5twI1gA+ZdovsMDtdeL+inWW5tECpnX7I4UXhQPCORTDLSFc2
         d/ImitbRjHjFYtUhrKXo9K8quOVj7weN89nLP3OW+FaKwY0qUbA0rJdkFF/+uamjMDiI
         UWFbB4MY//RexWXGZhujjI5cMFV2EzVM/u3ksQ2LrL3P1W2NYwdBxf4hVgM3tbFfvLza
         R6/03AEJPswekXPy8fiyk4rH77u8hUINUi5gwiO5Uy8ibZaxEofcAD7pamJgy85IBYY2
         iGSRZ+GhI+DDw9ciLWFbrkXzODTJYr6vCkC8NT6DFs0K+84DFw7IcHqAHpuJvb1vxhpt
         RgLw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521686; x=1799126486; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        b=RbCYQFzm6UdtEw2HBtHiy3Yh4fVNkDscyHziWBzaFnKo2U0og+3dAyxE/0KetxviTj
         vVbLvumLl6TszvFatVVXYeEuf8M7QWeTRWtY+66WC5pbL3ju61XFObOhX2KkgmKYcwZy
         jipgVQ7Jg85AZTa4CPrrDrP6RdHxgnX6xabds5+ZTehiA/s0UiT4ZxI22kC2SgRQelik
         zbwVKBnUU3EkN3swtAoEdEBgJG23C979SxzeTegtrffAECdDzx9JXX6fN5minUKEBf+L
         Epo4VqJkcg/50zsJYSIMqneapRpwkie28oB6bpVOaw6/bx12I11sBNOi1LDFa4sJb2HA
         KC+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521686; x=1799126486;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/FPhG2VEP/kht0XN7LAW/RZMd2WUQRJWRDx61D6ZzvE=;
        b=u6vfvNj2oXk5hMd6SFCA3b2zzZ5+J7QroU3eKWxgKL8ubAMI3Eq66HVFYmnQvV/NKf
         pPezWxJ1pM7+oZ5LwEAlKD/n9KDgHE7odfYM/v4Nh4gdeXnNlsQ7gvZf4OpDY10q4n4V
         JKsUFwT8Z3+x0RC8JqcnILuNV0UrM0pNi8WJ6oNI6FMBuKWnmmtq90gx0N6CZWhAYrQg
         2xuLw95yZlPSu6qx6eZk+aN6DtTUS9e4e+yFuvyEazrskJD8RtF7fyse1gpfemEUeJk9
         0T2JKAo3EBfhW7G+sNNIAYbos6bt3MhjsXOKPi7sypW8iM2+AgAHZc1YTEdK1qfnFave
         E0kQ==
X-Forwarded-Encrypted: i=1; AL+hErE30kd4jYB3WWFPATcMk7v9FhfR75dZTMHmfaQMvTbNaPDlbEsO1ZIGgL7WAK7DdFpXK2rVYO1dixfT8hSisxIl@lists.infradead.org
X-Gm-Message-State: AB4q+uGghB9R6Uu+s6pwKrLbzD2XOuxwTisKaS4sW3VJMd4/kBRA9BDj
	GN/FgVz+bmsV3IECfYbHAfx1oLNFKVAbIZinzqGrksLu1pfe+CdSF09Re786IvxSYkKmxE6rX9p
	2o+VIGoengHusa+MgJoCwBgzFggb1W9U=
X-Gm-Gg: AZFdTZckcZ4Ni4mPzt5t28I7o40r55YIBLsT8iS2+dpVLcLkMcuGU+88vzwACg36GRs
	QKbyjznPp/gTBQveXyYj6dLUZ4/Is9Z9LQ3F8yZTayLlIUKF0C7d1hzUMD7jx1MFrJGtrgzFD77
	pX6t/6IDBkFY6OVnwDJldUVVrCXhG53j+ptiZVGfwEN6gsmSGmLyOzeY3kFDRo3Vrxix+hQPYxf
	yGmOu7QYZimDRWUtBuZSLoP8T6sM/fDyrL/gXCQKZVu+2phseLAHSFoiiNykThHryef4J4ijzAg
	92VSWcD6aMXXt7yONW5tSZjQ7vzw+pseZ5SHD2DjxjdUkiAiYDyovcJ0DpEN8/wrrjAsSEBlsr0
	/EBBsmcdHX21N9/DhyQk8o0cwQ4cW0/Ng3+XnEuqeIKSQ+MQSF6M8PHNcqzS5kd5gXi6doqin03
	FqXGMU+/+pIOKJzq2VIXN113QuatqUqkCojLVl/Abn5czxaiRU7e5pU1yLXjrGTK979QXaog==
X-Received: by 2002:a17:903:2447:b0:2f7:27b3:2c16 with SMTP id
 d9443c01a7336-2f772152393mr146471225ad.21.1798521685750; Mon, 28 Dec 2026
 21:21:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228111426.153806-1-phucduc.bui@gmail.com> <acfe5914-e330-4ec5-92cf-f594edc72a1b@sirena.org.uk>
In-Reply-To: <acfe5914-e330-4ec5-92cf-f594edc72a1b@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 29 Dec 2026 12:21:14 +0700
X-Gm-Features: Aa3M54rWIu5U5DOt9X6tn2no3sCUBjnGmvN5YB6_u3wIa042G8t5uxrhhtmkC_8
Message-ID: <CAABR9nHuw9QLLt0ZpsUadKCSGZ2m_t39LiLdf-1nVxrH=AydDg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM
 clock management
To: Mark Brown <broonie@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sugar Zhang <sugar.zhang@rock-chips.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, cassiogabrielcontato@gmail.com, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_212127_260727_3FF8DB77 
X-CRM114-Status: UNSURE (   7.85  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

>
> I already have v2 in my CI queue, please send an incremental change for
> the blank line.

OK, I'll send an incremental patch for the blank line. Thanks!

Best regards,
Phuc

