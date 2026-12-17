Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82292606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DWl3XbbE;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jSJI/zv6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=; b=DWl3XbbEah9F6s
	rKz3JHrFDe713aYBNXjwfw3LtzhiSVEisoNO7TqG8EHKbEWL+/B64NEw9Pm0+r24LnCwoYJHdj21L
	80tm5YduiXKJ4a/ryhxemQ+bDahbgVSpyhbS1ZIcR5/LE7M9ARQDZQrXbqY9BbByte/Mx+Rjn19vu
	qaDemJjvmiwlAwU+9t4+Mw4QJPSuvrrhyAU6nMjrX6IE6dMyngbeRmdooeTuYodN7XgAKHjWlDISq
	tncLVXZ5MkXsY7KsY9DPXlI4kJ5lTp1DfP1lMbTNPPErzt6Bzs1kLuS077qgM3CcJ8Ov9qEO3/09d
	ABJgD4Tni2dXJvxUcXWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKld-00000000ik4-05Z1;
	Thu, 17 Dec 2026 23:20:09 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKlZ-00000000ijL-3Vd8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:20:07 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso687959a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 15:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797549604; x=1798154404; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
        b=jSJI/zv6q72J5TqaF2MUgv0x+pbrng59xl2cWLnO6FtgaRNCtkWQmBicTAcrvHOktb
         FWxWrKrTZ+AfD42s1E/4WXaDw6WLFprn/bOoG2cSC8wsPxoSuxxQe/mDii95IewWdxwO
         vWH/+eH3yRjU9RJbzAWn3KaBw0TBAqAQtAGELzlCJm3qNvY17zFvLPg1gc/K7ti7pH8Y
         XKjkXRYpsvj5p08yoY0HBP5DMrVNKT1CeoGzatM/2isf8tl6btkTLCpP21Bzgl5MjX8u
         ru8Kv3sWVgDIJfFD7a1Vgi8PPd5Bv8KWhzEmXuwF7a1twlG7cJkRrn24/kMeMj2LlzcK
         ImpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549604; x=1798154404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
        b=Q1zgx5yV1lKeWalUrKVwGzxMVQ5ZOH9UGDT/SG0YrGpP9D8OEGSF9+paFpWP2K/PXC
         Vb8hJiiF3rxqe4TmHY/eow4FMKB+/GPeGJRwkWtNRRmcgIRd3sEe++beQqcezBHptseh
         zOZZ1ewQBqEXv/QnP/BkyeSeo6O4cwo3KChR0CMLvhTSVl4P5hWH9c4lA6J5a36Fphm6
         rCwA+WJHuFjxYHap0fuFpq21fcZsGjuenkp9IjqBuyx3OYvkr6sFqs1XahjFmdehHiA9
         yYDpcldUhwkjWNejLHFPYbK6r0Mmu7WZNmGmp5vn/s2+NnDvBBVwnSgx03mse+COE3yj
         jEgQ==
X-Forwarded-Encrypted: i=1; AL+hErEyd3j4YB7LhyzuQmxuQG3QF9naVCJtn8btPgsyUXEauZGi66tsMG9fPsUv9XdAyvrMq0zenKHQfHYzpG6oz/+3@lists.infradead.org
X-Gm-Message-State: AB4q+uG0l1JKup3Xx9VWJ3xFx4BYR0AGoqlUa/QU+GJFqtDiSD5w2c12
	EuFbvvbi3iU6dz9NI9aRvd+5ppbg6vI9v6Q7i7C6opGYVA0HopspSXofly6WmqXP48s=
X-Gm-Gg: AZFdTZcE0/3jJpKSkEoIQHdluBwnEAd6DBBvbfFywCbIRoi1NqWk8mkBX9wBh2lpkJh
	PV8pYgK0GBOnGeQRlDZIaEkRauLUgAnBhyEPDu3zrKqUA8cV/WtuMuKRCpaBlRkhESsR8DtK6Fi
	+0AIV0UYYYMAC5CpDHIepI5dUfqRyB8EhLg8UGJSrTsknnol4Jg9BeKVH8Stkr5SNiHyzjyOb4s
	B6ZGSYjl32vq8rA0MqMrpysbHDu8R54IZ/1FwrUwb0gmONGIj+flU45kAZz4R6BX0berZKL71hl
	67jnm+DI/zj4yLcQ1Cb0fQXKOq4Jy41QAmxfpAxgThB037YLVYQieDcyR2bG2janzFsCalmcdOd
	jkwdrrwiwmTfWg/yzIivyD4ZoT/m9I3eiUULA6N2voII/dAkuQcGmsxVyHRBrqnjyrKXmT0eMWn
	VErYABfKIQ7jO8jDGkuMwc0tq5/VvuPaLc2VqFfC8ofu10R4vTWtNDC2ynlRZtDBkRFlPD0prGx
	Vnze1wjZdaDOc/eDiV0VqLQ845/hIrNfrRx4cV8bpXlxC1YhiQ1phHoBANaKIh59Naj8V2FFjxC
	nyj66RjIMuSADodjncRbCxNoOiP6RKp/qvKpxfYebSBQXX5vPb7kel4t7rYBfFBNPMyoW3ZG5c1
	hu+i3zOEwLnLJ7GbDxkZY0wdGPUVnqoWlNzc=
X-Received: by 2002:a17:90b:2782:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b97000dc7amr2454551a91.57.1797549604136;
        Thu, 17 Dec 2026 15:20:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm9662121b3a.21.2026.12.17.15.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:20:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>
Cc: Corey Minyard <corey@minyard.net>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: Re: [PATCH v2 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Thu, 17 Dec 2026 23:20:02 +0000
Message-ID: <20261217232002.2324723-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_152005_885098_789C9FAC 
X-CRM114-Status: UNSURE (   5.63  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew and Joel,

Gentle ping on v2. Corey mentioned on v1 that he wanted feedback from
users of this code (especially patch 5) before picking it up, and patch 3
(kcs_bmc_aspeed) is still build-tested only. If either of you has a BMC
handy to review or give this a spin, I'd appreciate it.

Thanks,
William

