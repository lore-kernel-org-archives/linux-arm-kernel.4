Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCE0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2+fZLazP;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EJDGg+lH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=; b=2+fZLazPAp2KAl3jjamltgTmJ0
	5WcMfKkfi54HvmW0/U5gcTCMzYjgXrXS1YS9b1aC8mn4M1B4ykN5wPVEdf3Fw+ZCJRpZavx4QuQFP
	LWPRQvhj0bgwF5C04yfbt0lGrc8DU1HiDw3KfPOu64r3m0CtAZGisvLGHSdn2ZIruNMXQUBcAwITr
	FnNB7LHpp06CDr6Rrqr9JD2qC/8ykDbijw9mJTqtW/n40Rzv8t1n4gtVKQiiJaEM9gosP2sljMUhb
	6/m0VnWsoSqwmanfXpyGpOJMX1ih5xLCl+dTorC8nQa8ZCr+m1LZjRt3Bipc0AVM1mmfec/7kb0Qs
	eajvJZnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXRu-000000041SM-23tc;
	Tue, 29 Dec 2026 13:41:10 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXRs-000000041S3-2666
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:41:10 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3282db206d3so10350426eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798551667; x=1799156467; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
        b=EJDGg+lHDK2g/YOyizjguZVGx5+wJL0tzFeQVfRvsK8jigvzeWT3p0g1omFDsGDIZx
         h2qT3t8GPkgMUr4lUmxUPB/g+zuyoPmtw7MkLJAMoPqHu6DgDgoFq6mrhpI7eEPjls5f
         nZJlWFaTuTfGGtph1YDr09jrek2c3GWPifvJmqRGRKsysWWYsLndR9rSEDCoRAd6kT9j
         R7TMTgJYNYNU9zTUszDPwuxWFdQZw9GEZdg3nMHIXaf7UiJ7EaAsrFisrB6oriMarzwI
         yqgcnrGSmKghq345re1qQR1SyJr6I+OXNt4nbxf6A9Rq7IAMNIycEZMUAx+VYI7KskgK
         kCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551667; x=1799156467;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
        b=NxqNjVHUloFxa3bnDjjQbeVdgwGk4OBlzus7X/6NTwAGGpjsjXjyKd2oxI6X9JyY7Y
         oFtKvUO4kxS0L13jO12UVbIVZpj5Z35GTWLGVGoCU+0YQhLPRTSqTQrV/ZCtV5CjWP56
         UyVmM4MvSVqEWKDIO0KcmXjn6AH0TIuPIErJxYMTfDgufvj8+IurwBpGk/OXP6Du5cd8
         qGd2Tchopx/+6QNWmxnUp3GzbtjL3gRJUAtBiDJEuvGCCMyI3k8G3sXCakpEQS7OVdP9
         GQwgT1vuCYLFmZTrmTHAlMAOX0fbvZQ8vf8V+TirrrH+g/HQGZQLNfFgRQ+scOYyQfFS
         5hpw==
X-Forwarded-Encrypted: i=1; AL+hErHLWSoARtxbWbjGbRVw0k/KDXIL95c1w4ivezs2ucthez2M6hyG9Kw374nnrOdL/gVnSIVzN08X90CWmBzDwd3d@lists.infradead.org
X-Gm-Message-State: AB4q+uF5LGP19sOAKGMqeOxt7fkcdO6+9mokwdqJtJt9I24re+0NJsYX
	yQ5GEQgNor7h2wAYda5GZizdC/NapXad/ZQXz5gUDcDAC7NybTSaSCJ8QgadrfScjGo=
X-Gm-Gg: AZFdTZdDeEVSX2KSo535mMKAsPqpJpo4IRHHrek2wufY0vKZNC5+3uAg2JD3c72aBoG
	9nt3X1/0UAsJfmECnBroSkfHMm+IltXhXONTD5BDI6gXM+MNCxSfRXx06HNuVnsLAzOjfrMjq90
	he6IE4XbL4r+nkEq5hKBkdCPBCnqCPiiWfNUSkAHWYarD/rq0d3DnILcmbtMnKKeapHxS1qslQN
	/6+p3qeWS32NsltBUM6vVrLNrQj8h9OZtjiHv5khE5OKSzNP9Srz5mEjc4AQRF4QGxoFpTUk8Xz
	FsUwVc3vyc+NTYhJ7f5P0bfkEFDbPFeGGuO60vN5UwldJRmZr1OJY8T+LQvubl0s9zre64PRMER
	58GcUqdnGhTEYBsvUJWx/plpMZOxOHHWzdruUvbeQUWuOrnoadrGVEXT3Dod48tpGR2YUU9tfwD
	E68iZ90rfSu1DYRKMXu2En0Vm+iWNveLy0v2zLCCHLGo9nNVmLlMxaTw4RGHIbzi03CMuwmkR4i
	THFmyF62Zvs8ym0euEBJqUcFGyq9hj6p3+qPCbbQg8xFl2gGMN4HEqiRxPDKuFtXceaz1FOH/hw
	kzV6eMSbA9q+I/pSD4da0pQlXFUmNaKmRkiiL/aqBmcEybVzHUhfmN9/TdNy2DvQmV/Pmi9xO8+
	ijWL6AfGhHg==
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr32082601eec.19.1798551667487;
        Tue, 29 Dec 2026 05:41:07 -0800 (PST)
Received: from andrew.office ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm46612076eec.14.2026.12.29.05.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:07 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>
Cc: Qin Jian <qinjian@sunmedia.com.cn>,  soc@kernel.org,  Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,  Conor
 Dooley <conor+dt@kernel.org>,  Russell King <linux@armlinux.org.uk>,
  linux-arm-kernel@lists.infradead.org,  devicetree@vger.kernel.org
Subject: Re: [PATCH v7 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za> (Andrew Gaylard's
	message of "Tue, 29 Dec 2026 15:03:05 +0200")
References: <20261229130311.189856-1-ag@ffroot.co.za>
User-Agent: mu4e 1.12.14; emacs 30.2
Date: Tue, 29 Dec 2026 15:40:57 +0200
Message-ID: <sa6bj645hna.fsf@andrew.office>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_054108_537608_53014A00 
X-CRM114-Status: UNSURE (   7.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Andrew Gaylard <ag@ffroot.co.za> writes:

> The Tibbo LTPP3G2 is a board based on the Sunplus SP7021 SoC:
> https://tibbo.com/store/tps/ltpp3g2.html
> It is the platform that underpins Tibbo's industrial IoT products.

Huh.  Sashiko's spotted another two wrinkles:

  https://lore.kernel.org/all/sashiko-outbox-291584@kernel.org/
  https://lore.kernel.org/all/sashiko-outbox-291577@kernel.org/
  
Sorry reviewers!  I'll fix them right away and post v8 shortly.

-- 
Andrew

