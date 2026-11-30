Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08E9606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DG1YMP4u;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jc0713em
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=; b=DG1YMP4u3MQ3k300GBbGEGOqwU
	ScdsSZcJCBeNr09HhMuwg5NWPYA36sK9ANjCZAwBRnTBAVYV9HjPZ3zrzLNvse2ztMXJSoMzHL6/D
	HVYGzX7vfLIMz73q6b2Gzv4y5dzQsrvk8suz9IGrObmq9xVzQZnv+WYZSo17qBrgtfNDa+nxvscwV
	i2xg0LmIzXZY3fMiJ378/ei/8wSdvFpbjaO59Fxv1sMWzoqaBBkxCemrR7z87GxTBt7NFplMUf4r1
	FsTkBxxFvX9tS81ibLxwM9knxOmNLUf7hipbdqOQQnk0yPc5BEN/vXbgn5DPWCyGpJHt4aIIIfpiO
	p+VF6A+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx9l-00000003qs3-0YU3;
	Mon, 30 Nov 2026 08:54:41 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx9b-00000003qpW-0LlM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:54:32 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38692f62b22so15086828eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028870; x=1796633670; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=;
        b=jc0713em1Ei6dcrbgKR7SbqD83Mz4/GgIZHy+O0BPZfPD8gnkBdFVMCy4Z49LfoMpe
         Jd7SFpKiCHOJVfvk3Ar+XOoLtvRzqMyzPOqAB+D+DFGLHms9sFdqNalqOgW2jR5XeS2x
         vRdhsx+PfOWUQyXjrFkoJFAXvRvcrykW2s5q+4MO8mEzCuF02O5K5fgW+MJHc/Rlsnse
         VwgEd5TLR26Iy4LoNXTGKmz68BYGjF0PKDeU/4fxRQBgA5d/7pnOqY5oBICbwgcs3dlq
         HmCLAyQ1Dlcso/iBbm3lBrsPLxDSj0XLmJJxBWsO7z8KkPGCJczneY6sTLSXyRM9U804
         aH1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028870; x=1796633670;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=;
        b=SNboGkbvpSmBaadOzY2jOd1IZjJdThjPOUPLPJ2SP0yrYsyOKaNz9QhRtUIbvBWadA
         SMsC28/AkE2uTLSmfzvqrcAL73+h7d253eDktQjO8jken5caJ1wUeHb/cA7MRkVy7KSg
         p99jqIItPBvTOIPST7RGDJVS66stezC3BH8Wo9fZau6X3rO4mPSEMpPx023fYmyOXvfW
         /8ZSzSV4cMOmQD1yMWEAeN0Tqr7KCK8RwpA/Mlw6Yqt3OMzt/SLYTqNnbToFkzCtFJh3
         cHSoOK4yn4+iVOug9sYm/oxMiNjWR7765CQJaEeEKFU0ZPZgmID8MQvbRGRKu7WMbijs
         lbzg==
X-Forwarded-Encrypted: i=1; AL+hErFLrGkclyzoqwFz1s+YA/sKmGDaJ4lenXWZ8KfSWI4IB7+5RdrQaC0DD028VScA4A/qu3YwQVm+P5zyBvLq+hKF@lists.infradead.org
X-Gm-Message-State: APuU4Z9jXljgXY+cAwMvfP8QsxRJZu5L2Q6FW9USgj6+Qdz2/NRQQPyY
	LOGLcXulLhSlUAhU9nOG/X/stQWKF5NNuESdgVRDBNvLwt5Lgxz7M9tP+K2y9jWmLhg=
X-Gm-Gg: AZFdTZfW98Ho6rKnTNhKtRluZSsbDPNQPLlIKc5r8zsC7doxYdNoznCDYKnal0v+zyB
	uKHBG6OZgeuGd8ItsVUEl+iuZexiU19I/lOTr9fvDRG/ktn2DLwP81qDSU1BSJUusk13guze4BG
	H8nGqmxOk8ghGtvVVoPIsQPj1hy5IRZI/AbmKGaxTInYFqsZzpbSlVA4k1TLvCaNByVeNEmrifG
	57C41Sn5/ifspFyXoz4RhZ2Q4heKTWypZMs4xHUsbGD11VN/tcP9Vges6G+rfkvKDdYbekgk+Kf
	e9SvZanxL9xnI/6AQHbIq7S0/nsNFyZExjP84UhWs/pKj8gRI7pgfyDZxxK/kM6zQ6MC7IbVTwu
	nULR1dXZXfilw+IfIGimbz1s7PkwqsCaTa2B2ngQVbS/jGG77/lrC3J68g88IK6KmNOQ/+Ab9Ra
	zxjIj5oehRRnY0AvnkI8AgOwkaC6ANu/5taoShym6GNANisZNG+dpVFk80O07wQ/XD1KyO3mGI4
	9eJLkdVj+Ldlb2V8ecLilVfKUHqZyLZ+Gbuv4uMNjNXeZ38cOEf2OvIC+tkM1rqAiYEUiESx1wz
	D1lA6dCAj+c17W2zxs2u1/EsKTQI3Ozh0w2HOIij07CqNG8FYCvD
X-Received: by 2002:a05:7301:f02:b0:384:ce59:5e21 with SMTP id 5a478bee46e88-3856f6503d8mr30801706eec.32.1796028869711;
        Mon, 30 Nov 2026 00:54:29 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm166247121eec.3.2026.11.30.00.54.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:54:28 -0800 (PST)
Date: Mon, 30 Nov 2026 14:24:26 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafael@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
	t.figa@samsung.com, kgene.kim@samsung.com, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH 0/2] cpufreq: Add remove callbacks for s5pv210 and SPEAr
Message-ID: <aw05wvG--GElelL2@vireshk-B250M-D3H>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_005431_129208_25212B74 
X-CRM114-Status: GOOD (  11.31  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27-11-26, 19:33, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Unregister the cpufreq driver when the S5PV210 and SPEAr platform
> devices are removed.
> 
> Tian Xuechen (2):
>   cpufreq: s5pv210: Add teardown and unwind probe failures
>   cpufreq: spear: Add a platform remove callback
> 
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Both the drivers can't be built as modules.. Remove path is unusable.

-- 
viresh

