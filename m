Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BE1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ytGpn5BZ;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I/EnrSzg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=; b=ytGpn5BZil4HEe
	HrHhZAk9fNLSkxV9Q9ql7Kz4e71MKiWS7SzoAndBL8yfdEv8LhlHWPCxrLuLvKbktq84gpjPLupLH
	5qBmrMdeOlmv3POgt5ugab2hDlDQFbolQe5d2REPukplJ/VGwDmL5777DwGxzi1CoGJvJ58pFkYeh
	xGQwqQP5OtamrreB4IPzxKbYDTrFTdYIU5TN/MeGmSQ71rAqrbke2oZKmU/BU8BWKui32U+Fthvhy
	gHNGZWfee549oIIP0bTr9syNkVOHN/UxqR10jiIaIc+GDPvKkFVtmro2YD9SCtg4dXjUb/XAjh2Gu
	BOEDiJTN5FumERz3oFKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCf3-0000000BAHo-1PKd;
	Wed, 09 Dec 2026 08:04:25 +0000
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCdV-0000000BA4p-3Yt3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:03:20 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so183907a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796803368; x=1797408168; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=I/EnrSzgUsrXlt8Tr6y3EO+/B18Bdhtt6zfYqJPb8zJLehnJK2Avk6dEcTKChhhl9n
         9r+41l47EEnoLtlgGb4bgfQy2FiOgseUos5VYqajKRlp45rrw4Hp2Y0jGx4GehvrOsUx
         WHaELGS4sLyRSHIRI/ArreLprBdRaNvgroyY6esPR92cQnZVsdfHjygC7a39Bmk2atV0
         pREl9YkY75JIwSNk1NXHJVywSjJfJ3JlBd24X3Ae3QXfQE5xtsGdDfPLRQW1+81Qs+Ho
         qgCQkXWJGZdvgApbslCBy/FGQMUVz0gMoh9WsjXt+NCP0W+lX4utalPsRBtq/cNdSywP
         W5Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803368; x=1797408168;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=HOn7XKC3eqlCkFkqenET9hAnW8DctuvrqnAxhi86SWclC5UMWXD2XC4oShaN+jAstC
         BxYUSNKAUA6SCy7NNNk2Hj1/jgE8M9nqHj4YwvDKlJy6U/sV6SJKbRjm4+f0hJVS7G5u
         pJGbPB1zd3xUoqV/64yrHXp76Lq2bbNxoeumcbvtvuh8exxno6wOcHF7bNxagrNSIFrO
         /pleebuK7nONUK6xlcjbNHmKDIBiy4vB4Hbe5fOjEcc3oGzc0Ubzsd9zrgLA85Umn/xu
         Wkcn/+nI9qj3NPtPnokB1G8ZREDX7zGag2EK5ZagYcz2ELhuDLBhFDGy6dQliGxSMIYT
         2n/w==
X-Forwarded-Encrypted: i=1; AL+hErFPulm3F1mIztVKykzJGM9dTwHNa5Ax/tMvfTvh6TwV56Xy6OydkaVv20Hyg85Ju/7I1TOwfsJrUOEBsccJ4X9z@lists.infradead.org
X-Gm-Message-State: AB4q+uFV32P97G/7VpTncZOSQeG+DP6DbGGQL2ymc+ggMbk2nGtWW4/Q
	oxhoYiIFVvqa5eNAeU5o/HGIhczlBF9pVV0HygCndH7kL2aL9OIF7DUuL+CPlNlGcw==
X-Gm-Gg: AZFdTZcWOsXKF72BohyGpRMR0EkxiQ7QxSZ00RlMwXfUU1JwQXo58QRqymgdchbQWSM
	FG9BZ1t9eZrQnla9yl8NWRF7017khG93F5mWQrYjkhe312UzkZjgYcRTNH9tGu0H87GhWcPnew/
	RN96JAQzNG854BvqQ/pnX9x3fmF0F0ZiqPnbvpZkBtAAVMuWpBWkU3eCwTBaj2SB0qU4Ji6WY4p
	PRIdRQrS+GaT4KbJoQVe55rGRu3PD8xybcbQ+KX2uAZSrOUCllFa1JngAf617o0mKo9k4hScPYr
	JCgZRWRNrx31igMt/t+C6/pqEMj5gu1CRWvD/fGoOhAzS3g21piOcxXy1LV2fbKHYBexzdmfnPN
	3Q4/MDAYvLKLV69MzEyeAieqI4smmqniuGy4qsOGHoeouXNjXwTuXzsl3iPg6JxDe/BHb+j+HqS
	khbmQ9+G7BNMff8hv3LkD+9C+fBgHADLrwHeyqb9/39WA8MC0nwCpUDDs1nYmeWMcZEehE5ZP8H
	/lKNYrMIa84uDDfX9eA9w08yO3ggp07L1+YPCcEP+PD5KgieMLSvMKvjqEye9b6I8ArqGqJeSgY
	qjPbQp3y7eYdVqmZ23HDjpSk6M1ORBaI7OYG2Kes8MFlamjPJwJs8oCZQqSVA1Rhvh9RoWtvQkj
	FsYZDlgKKHBwxgfT7AAZICvfDC2nyIElpoAHnLJjH
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b86f857ca4mr2337923a91.62.1796803368094;
        Wed, 09 Dec 2026 00:02:48 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8733fc8b9sm1225639a91.2.2026.12.09.00.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:02:47 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  9 Dec 2026 15:02:41 +0700
Message-ID: <20261209080241.628879-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axFXhmo9SIPVT_F0@arm.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_000309_569940_E64E5DEA 
X-CRM114-Status: GOOD (  13.56  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> same problem with a 7.3 defconfig kernel.

That is true of defconfig, but not of kernels built without ARCH_QCOM
and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
BeagleY-AI, and a 7.4 one does not. For those kernels this is a
regression in 7.4.

Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
with the basic approach; 2/2 does what Johan suggested, dropping
generic_subclass so that the driver's probe can defer before the
device is configured; Sashiko found no issues; I have been running it
for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
not been reviewed by a USB developer, and USB is not my area of
expertise.

Bartosz and Catalin would rather not revert, Arnd has not commented,
and Greg offered, as a fallback, to take the onboard_usb_dev fix for
-final. But nothing is queued yet, neither the revert nor the fix.
Thorsten, could you help get a decision?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James

