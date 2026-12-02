Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05C2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eIoxTQO4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BDHyW4YJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fk3DFWPP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=; b=eIoxTQO4ubQXQK
	0yNVvNQ/JM1HLsB1sUKsFJJ6CPpEDlJmU91zBhoS/hJDviwM2EWuzMpK1HoXaQneeRLzbOBRjMSaI
	B/cI0sQ2FMy7zu5yCX0g0eqmMZ2yJZepKTR4Cvt/U0jMoUGhJvNM5z6JCEE6lKc7vuBjQNobe4ibo
	tN1ubj5UqlHk+7KfJM1ByvDEKM88bDKlk1T1K9GyGT4hG5xSCh7plHJfdcMLjxi5zJVZsV3KDuCvo
	fIv6pHbh31Q7dyfwGik57KloPKSrLov6BsndqQ1BH3aXAlrv4t/81N+QqdQx31Xx3FA1cC6G9ZoRA
	2mW4Qi8gA0w0Xdbr16lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhPl-0000000B8Ab-0ZnE;
	Wed, 02 Dec 2026 10:18:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhPk-0000000B89n-2QOw
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:18:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=; b=BDHyW4YJwXm7ylK7Z/C6tL8Pco
	WW32D21Silj+XaR6lnAiJbsosgzoo3XQnp8wPwlGVV01ipibs5krHvrzflPQpJuaA3r5IPK0HrMaZ
	BpoSZaS7t81QLW299wuu+oFCEugw1Fji9kuTDLXc8IzRf/cjfW5bT0CLmcAxzNtpgNLKHFEhzI0DD
	bDNLNJhEAoNWL9tpl7KGmubR2fI85WVDgg6XfrepT39FoR7/NK5gvLFrZ62mcca0Vb5K7QDF+MYrT
	DsQAcS3z3CNO2MQC0FFynLsl3Ybu4Ako4HCyEeEfKLfv9uy62BCZhHYgi+2mb3eyhuFvl2TVINF7S
	kvYBMOGQ==;
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhPh-0000000C9XA-3RyZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:18:15 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11979455e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206692; x=1796811492; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=fk3DFWPPHRVd3fIAKyHd87ocHKgW7OxHlgXDSoZ3TgFAR4/AmhsN1TwnH0MAuSeuqK
         KepFB/DqHIKJKCOSv9VFjggMNxDfD+kxqVIndVXpdPLf5JB3TfXxtl2IYkJBhLDys0ke
         TmPIRGKo1Z3sCN5x3Qzc7Kc/ViycoNqd0URn3jR1VQVAofmSq8uacBZ+a4tcOxQZg8uX
         iybb8obkIT9aTwum4bgVpoU0E5xsx3hm4YxO246Qb9li7X938ValWM318OzCTU2CUDxN
         KmWl/7T1vGBgkZdQ/kJvfH2vmbz9yzx+SQ6FyoYbqi9JGftjVo2h7YJSwP2QauM7uSYY
         7s5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206692; x=1796811492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=i8PgzNsX5fgk4YFagRrGeUFQEJr137rsKL0DkO5hHc9HgJ0Hep6n19h0E/bvTm9+T/
         xSfV4ywFgcgHTdKX6Omw/JuxQOB1k9wxvLu4vEPaDlq0mTHZn3kVDu/K3FF0QUpeUvuz
         o0wbyL3zkqMJmtjn6e2D0GxJ8CmfbD2k08hPcjOapoz5rkyAeRurvJBAhywOCvEhLSpG
         BZr6ZQaEnfvaDBUhuCbTMPfnk8v41qbbPxrJnQYuwJE5iPel03YRzR6sH0/vLuypm7vb
         ofMYoAkgom9h20xAhCGmekvKklDdxyZWJugvuqY9bNfczATdugjPNjH7zGjLygeMu/g2
         MPgg==
X-Forwarded-Encrypted: i=1; AL+hErEym5Yty6hPXo+4dNtjzA9RpQjFhA+4NVXPF4XM7NOM4Nu2exhjc5jkYq5Ss3RG6TFqygEknNTz8dG+ELpCS5ij@lists.infradead.org
X-Gm-Message-State: APuU4Z9I+MmXSF8CYwW7kJD3VCKHBc9qPoinY9r7DZMZxcDXSO2Ispo5
	LVpc5gGRU/4x9JcD+dYEMKV+dR3+QLvZjO6hHJ049tVBBcc+Sp+78/2W
X-Gm-Gg: AZFdTZdq5+eIT17yXyk31m2NnnHdNBBJX+PYhFSwxA6jVjZPZxX+omkqW7K1Ho7wojT
	UgBz+TciGiQvZbR/4mi9tAsXZWGXah5alH6T6zsaRdL1qqK08ZcmrcUMtw5PKAHb0EaSpaf+rUA
	uLaiddloj+FJktIxifLL/lF56WtO4T/CYBMdNt3JbTd4fIbEcpRJ7FxCCMVITWvBOPEIwQWvSsq
	AlClLR5+0t3A0y6JPtXDjx5dm88Vfi6+mrw2a1f510Kd1q5vLot+YaA0pwhO3eX1h0tanOibkna
	TbygBMnMDdhHzubl0gxtONh5nSOblrTFqpONj1RDu9CWz6u8ZlzcH3sVHnqh0WmAzlCiB9XHFe4
	bT9TWKgAawlh0VKZVEb2Q7zaOq4DuHjq0ipogEujYYDHxydB7zZ0iJi1QIcHuuYIIMJyMAGsvbX
	KioywL5Gbl8dzXcdCbVwh+pK9/XMRVigRLiy46aFr+cLAZVSmSVqctBwCRFD1mA6nB2XkpbzsIx
	z/T7XH1KSZHsSUWBhYGh8UcQJ90VbuBYQQazsiMdlp6S+QAgFbahlQX1pRPOUBXUdkxS3Pz/udK
	UlRgxsv2lFeNaVdFtOvbZ/6LFz0nayGFhiRKD0EMdv9uOw==
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr856749115e9.17.1796206691699;
        Wed, 02 Dec 2026 02:18:11 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm430354255e9.4.2026.12.02.02.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:18:10 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v14 00/30] crypto: amlogic: add support for G12/AXG/A1/S4 and misc fixes
Date: Wed,  2 Dec 2026 11:18:09 +0100
Message-ID: <20261202101809.119906-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
References: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101813_796263_14CF5F7F 
X-CRM114-Status: GOOD (  13.92  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Thanks for the review.

> I see here two versions clamped.
>
> Do not attach (thread) your patchsets to some other threads (unrelated
> or older versions).

You are right, sorry about that.  v15 is sent as its own thread.

> Incomplete DCO.
> Also, missing sign off.

Fixed.  I appended my Signed-off-by trailer to every patch carried over
from Alexey, so the DCO is complete now.

> Honestly, we don't do this for each binding.  ... clocks can be after
> interrupts ...

Agreed, the "keep standard property order" binding patch is dropped;
clocks are left after interrupts as before.

I also went through the remaining automated-review (Sashiko) reports
against v13/v14 and either fixed them or checked them:

  - fixed: hasher double completion / DMA context, per-flow completion
    initialized before the IRQ, key/IV descriptor sizing, CBC IV reload on
    every hardware kick, per-request key/IV buffer, algorithm pointers
    cleared on unregister, and the bus clock is enabled again;
  - not an issue here: the reported key/IV DMA length (ctx.keyiv.len
    already covers the CBC IV) and the sg_virt()/sg_dma_len() coalescing
    (no IOMMU, dma_map_sg() keeps entries 1:1 on these SoCs).

Thanks,
Jose

