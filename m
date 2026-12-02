Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428FC606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m6l2smME;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SLOgKNpt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qiaOZhg91A6HT/vzLMDgVwe5uOitCnEamxqkAcdjqw0=; b=m6l2smMECAjGkFPNxwDCLPwpPm
	fCKzmSXoj6458+Oljlag6NKhuwdm25WFDAYhc7pQq921UdGNuzHSxRPPgXujcGrk/RUfWcYCZf2XC
	qq8fE1kAQFIVQbsoYe5bFakW1HRnuvaUk1Sc2dP1pRLwAN/6YKWm76Ezx103EyLN9KyVYqw+sSDDZ
	smi5rDOMWVF6vkgAowDtxHRTtTBlYdcI/2ortZWCZzx2epG8xDmwz2IrMbJumBhmVcMwfiVOk0UuP
	3wdQUTpkVSUQpvh6mB3mGvjOV4O8KWfEcoe6MYi1cN6p3r7GML3TSoCcVZ8s7+cPdWZSrKyQBsbsR
	jFuu2nWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk1d-0000000BYDd-2IZM;
	Wed, 02 Dec 2026 13:05:33 +0000
Received: from out-191.mta0.migadu.com ([2001:41d0:1004:224b::bf] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk1Z-0000000BYCt-3RTU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:05:31 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=qiaOZhg91A6HT/vzLMDgVwe5uOitCnEamxqkAcdjqw0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796216727; v=1; x=1796821527;
 b=SLOgKNptd6NgzkK+jb4pp5qFoCRDWb/VJcs2hRTSHLsPxWYWD60D03XbI6GP47N8PYGTA64F
 9ejUhAe2K5XV2SUuShm524HnDo2C1UwrpC6aBTGDxssL9vcYEV0zYaovsNSHtaVS5d8T6gVYTDs
 CoLhaHHFDZYV9f6NXW+ByE2E=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id fb6c14ce7d87dc76;
	Wed, 02 Dec 2026 13:05:27 +0000
X-Mizu-Trace-ID: fb6c14ce7d87dc76
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so4086e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 05:05:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGs9pCpAJpLD7nJG7DbAdBWHAVfFCKwO3tfM+GHMLtU37YJaA0fose+0uBVhQgrRwrR5iMzUq73jo9/UcQDYYLl@lists.infradead.org
X-Gm-Message-State: APuU4Z8JnSTnbAPE1gNMXsoDExiagcZ5fU7jhwEPKPPZ85um3BtQFN5l
	tqOVkdYbpkr4KkUQ+D6mZXuKs/MJxXEYYNLAHkpWMoWzHlxhyQa8IRciWecjkrkJLYP57MahqrH
	Ertrnbvv5eywhOhXUgV8UdL07PVDIsQkNR852SzLJ
X-Received: by 2002:a05:6512:3042:b0:5bf:f84f:1d74 with SMTP id
 2adb3069b0e04-5c36e1e88e8mr140739e87.13.1796216724227; Wed, 02 Dec 2026
 05:05:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-8-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-8-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 13:04:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxU-CPO1x3tyFp__rTMnecw0rkiLHV0NhrXXJWEhmX-1w@mail.gmail.com>
X-Gm-Features: Aa3M54qtHA76sk_sfDEnHXznZYxwlX4IPiCk_BE8pOXGfcYWz17ZU0UffAIGVx0
Message-ID: <CA+EHjTxU-CPO1x3tyFp__rTMnecw0rkiLHV0NhrXXJWEhmX-1w@mail.gmail.com>
Subject: Re: [PATCH v4 08/13] irqchip/gic-v5: Invalidate ITS device cache
 before freeing ITT
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050530_144069_AFB742FA 
X-CRM114-Status: GOOD (  11.65  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> A cached device table entry can still reference the ITT after its
> memory is freed via kfree(), even if the DTE has been marked as
> invalid. Once the memory has been released, it could be reallocated,
> and it would be unfortunate for the hardware to interpret this as a
> valid ITT.
>
> Invalidate the device cache and wait for completion before freeing the
> ITT during device teardown.
>
> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: stable@vger.kernel.org

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

