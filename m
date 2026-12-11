Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655CE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IVKLwwFV;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VbKWZZY/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=; b=IVKLwwFV3A2JuS
	no+P4cFHAd4UY0MFtrcKiEGMmCXTEUc6FBNUq9GUEpRR/oebkS84Pv7wpSdlLxILJNxB8b7HIcMY2
	sX5gAhDWOoXbZoiX9/T9JwM0S+igYVJJqAExJAlyBYIR0ZEJt9xGJ5gYakC5gtHSN8p9sY3X8tymL
	melUrv25WXBs4kzs8PTJtURfkTWr76QpnL9H3eHppufcY7xQqWe8lSSGeCvSC92tGrPdvTImRBfYy
	GEd12WmLpRZESjXfEVEGaUr8ulO5GfqjekbosqKa4F/kYJnm63JkjfBAGlPu0hp6rl5/uprCkA679
	YtCQhGnq3KS5Z1DHxbeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc38Z-00000001Ftq-2yZ6;
	Fri, 11 Dec 2026 16:06:23 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc38X-00000001FsQ-2BQn
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:06:22 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8351125e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005180; x=1797609980; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=VbKWZZY/B10TPrP2nBuEQKHuRWYStjFprpI/TMBx8TteTjz1xec9CDs56pJC6XqxK7
         uiGnKMf5yqxpfz+YBSrr59XX42LWwZzugkWMvq/pfe0bfPWVWgZB+LNNZ5eJZV33hDs5
         BeJHpcPtclOZ8Sy4i+pyEUZpCqTLNs0lMrFmaCOF9nJtvUb0QaTA2zxMFd8eHf/q2dFI
         kfEhEJf8jVb9Dl58cDl7jH39LHuR3MKmECkJB2FkwuNpRpojFPQ2P5F4uDG6tvYG25LV
         fUtXccAKks5bTxAmMRtTAr81XnMtCbYVRJ/TUAVGbpRyLIAY53Jtw8qPZkrQb/+/r0Q+
         gBCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005180; x=1797609980;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=NiD0PghIRUA35GC0l9RXg/JbiCc7ocHuHJIgzsCGJ+sO3fpebj3wS4ZMgJu45elbfH
         kI5BQrTEdMxPFVyrZMVW2fN96Ei8JqOzvo7cFS4dYJT/p9PwvOt2QrIAur+iN54ZXf3K
         rD70Okrc/5nkw99IMsW8ocNaheziNNBdjjJa9yIiOIKkrQp1iDauUQZjtwbeptw6tx4b
         LONzh+V7/EgWcb1EQLo3OMwz7CEVRJOlJ06OLtdbDpwhdbFgzZFf2viNK3K6yLpU3CT+
         GU7fafp0PKogOubYplqbyy8P2R/L6FO0rYpCqyYV3I75Ce8kATBtX7CdrU5IS+J8KJb7
         dSPQ==
X-Forwarded-Encrypted: i=1; AL+hErEeDjIvjQEAulv8SbhwYABFNDu/8KNZ4oECFfl/jmP2x0zs/1Mip+RYFio3kJzlTg85ub+jIL98MEBWhzUohNZL@lists.infradead.org
X-Gm-Message-State: APuU4Z9fLdbPRznG4zNqAOD+DmHA7CZ5EgamYFD4bhSPL0VJLhNkBukZ
	7UQ8dHC9JXFdx+Da8wCG19Y7En8a8GNUECSuo1yznmLIEy8/0flnYgdlpOKhr8wvPT0=
X-Gm-Gg: AZFdTZfchSg8wN4eB2q7Coua4o24hw8xScJEKDImSZFMKhAMl4nc2hGy5lTCy/4qMOn
	u3pwYdYDKDwT0QaCrwjeppotJFTMhYt7x/+7Y0AvuoIyDQedo8wB58fjEpcJ1Q7YPplm3OkgtKj
	eBY/0TpJGbOcVisjkS5Fu+PB+E91VPGi3k/H7E66gb6LVqBBYGsduiHgu+1NMEoD5CsA1fh3fB/
	5Iy7+RXN35oW2E2X0VtkbUqYFQbfkx7bOqLFq2dNWGEx4TiASVY7YggdyNuE1SvXystPyh6stME
	gNbahxXFkvV3ieuIvjtM5Qb5KDOn40psK1ch5nGjl+qXQQzHRHo+I7BJumzH3BahwdRb5SlyIPa
	ftLSrPTTEcgbuhw0hKRz2BCM0FzsH7+Mlo62bRLRKEWaprf5EdRbMiCU20LGU6ROaLZKRcRB6dp
	4Z9sN3nz18otPO8KAcPwDbeLIxY+DhJkk4j8X/3PGMfrvKqj6Y2c5RXhwuhadUDdrPar1sU/IGq
	54EfFnbM6cnXLqi0wpWMFzS7zkymniPFdSXbyQCcs1t8UCgkTKI8F0j4eaECCuz3QL0bUXuf90J
	LrMxb8dFIkcMdxj3i9MfUeFnNT4JSK0P/vKCO3sOgGm5b0HQ
X-Received: by 2002:a05:600c:354b:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc27b8eb0dmr61367615e9.27.1797005179746;
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3423487d0sm6050075f8f.34.2026.12.11.08.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFT v4 01/14] clk: divider: Fix a division by zero in
 divider_ro_determine_rate()
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
Date: Fri, 11 Dec 2026 17:06:16 +0100
Message-Id: <179700517684.4130260.7472757098928653334.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1030; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=gFywbyQhtvFcKxc3BGQ7HSOAp6kWq8bOUqXJTCN/F4k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lV8XlfeFG3ev9VJ/sVE941/PzRNmtavv7b9yWW+T
 h2ODKPujlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAExkLxfDP5vQVatZnO7Oevbh
 e3/kiiy2MPtHr34s4LHIPbS+zNduWiTDf/8khwXNn9a/X8NdfO3B7NcSkxI9etTZxWwk9sV1XZu
 fxAEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_080621_577822_6B0D4362 
X-CRM114-Status: GOOD (  13.86  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> divider_ro_determine_rate() decodes the divisor from the register with
> _get_div() and then uses it as a divisor. Nothing guarantees that the
> decoded value is not zero: a divider table may not describe the value read
> from the register, and CLK_DIVIDER_ONE_BASED encodes a register value of
> zero as a divisor of zero.
> 
> With CLK_SET_RATE_PARENT this asks the parent to round a rate of zero,
> without it DIV_ROUND_UP_ULL() is called with a zero divisor, which is
> undefined and divides by zero.
> 
> Treat a zero divisor as a bypass when CLK_DIVIDER_ALLOW_ZERO is set and
> fall back to a divisor of one with a warning when the clock does not set it.
> 
> Since _get_div() now handles CLK_DIVIDER_ALLOW_ZERO, the condition of the
> WARN in divider_recalc_rate() is always true; simplify it while at it.
> 
> Fixes: b15ee490e163 ("clk: divider: read-only divider can propagate rate change")

actually it should be

Fixes: e6d5e7d90be9 ("clk-divider: Fix READ_ONLY when divider > 1")

-- 
Jerome


