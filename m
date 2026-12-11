Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF5E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S2865Vb3;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Us8SySqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7RKoz+7D+rJgPFm0L36YHDgEHMCPlHbASHSqH2eQ1Ws=; b=S2865Vb3tUJJ28l3RE+cMFRAuT
	fKa6vQ0UNMtLxCq/4pDsEjfgWDOma64VoVgpozPvsG2aBy9NfCaz7XeOubh8juhKaAwXU4DUTPcZ+
	8zKu7uE43Bjfev3xXxA0MSD+Tn58STa6ZfaA13wNDur6j8gzvHQAIqir0vu0Si6L6m3l1tRWUEpDZ
	oD1yvgko9kxBGc9S8JJbtLCrQiLUp7zKW0JFotV5iwVmbVZNfybvh8qQz5vgnQK1/rF98akd/HjMY
	kt1gU90V1rnkfNm86RVB6/Itwr2aONWT+zrO+Obg4TpPWGIeJHwYlW2F8AxeMpPqsr+kBYgBkBn80
	2uQn80og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fG-00000001Vfj-49Gc;
	Fri, 11 Dec 2026 17:44:15 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fA-00000001VbN-1zVo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:44:09 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9DE1E1476;
	Fri, 11 Dec 2026 09:44:04 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DE3CB3F7B4;
	Fri, 11 Dec 2026 09:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797011047; bh=jnBbjtc0W+1znUNLSU5SmaLD/KJr4TcXrPPQtH++qJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Us8SySqX0XHdA+M75Q5hz/M6qPL+B/DIXyWw5vfWnSmBbAfhng8GiTJHpQ93nXNJn
	 /p8E2AtbWWfePYbJ2ZvkfWsN0zc8uy3kaO7nd/2G7DUUKUDeKmVgqp1q8Yi8aItCVf
	 opns1dYiCsvNcS7fYzyOJRVaV2Ft2xvS8fGfyw+M=
Date: Fri, 11 Dec 2026 17:44:04 +0000
From: Leo Yan <leo.yan@arm.com>
To: Eric Chan <ericchancf@google.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@linaro.org>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
Message-ID: <20261211174404.GE7232@e132581.arm.com>
References: <20261211155614.730489-1-ericchancf@google.com>
 <20261211162013.GA7232@e132581.arm.com>
 <18f042e4c0b6b0d4.3137322e31362e3134372e313234.d8b9e.0000sendgmr@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18f042e4c0b6b0d4.3137322e31362e3134372e313234.d8b9e.0000sendgmr@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094408_553318_E7B793DE 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 05:23:21PM +0000, Eric Chan wrote:
> Hi Leo,
> 
> cpu-debug and tnoc only use pclk ..., and for AMBA devices pclk is
> skipped there because the AMBA bus already manages apb_pclk.
> So setting .pm on their AMBA drivers would be a no-op now.

Good summary.

> Do you think it's worth wiring up .pm on cpu-debug and tnoc
> in a separate cleanup patch now (even though it's a no-op today), or
> better to leave them as-is until needed?

Let us defer until needed.

Thanks,
Leo

