Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA60E606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IGdAasH/;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AHLiT9b/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5uHPzLUg/fPvxtGICtW4IDm/eeFz0McI4aMZ/pdyjOw=; b=IGdAasH/O0VAjN
	X/jAgqAG5L2ks04bPFNQ5LZKV7c514dgNKkzQrOoodavav3rg8J+07Qlle26Az8mtmylyZ71l7Ozl
	+twWd4OajWrQ9/1Sx8kNe2oQvvy9jVMYAYVcpGcnHm/h/BVGLdbp/mH12hNrULwgrXT84N1SioJo/
	l41AOqLjub6ckepZ1M+Uy129tPikEHIWp8qC/BJYBNgqJMcQnh0bD/qakoioK6JFP9d5UE7TGEohj
	2zJ9Hml9PuZ5mtdO7aJgq3B+SjZKw8qklyjUd75PqCGmDXquSn4GQfIEYjFDKU+v7XjA60N8XTPqC
	0YDMEkR/UJY37Ph3jx/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4ZR-00000005KTk-0Qtr;
	Mon, 30 Nov 2026 16:49:41 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4ZO-00000005KTJ-3hc9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:49:40 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 82F1D1575;
	Mon, 30 Nov 2026 08:49:34 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D0CF73F632;
	Mon, 30 Nov 2026 08:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796057377; bh=0dvtg0IWRe5DzM53vZlBCRgx2JXs8KIggXkla52Pdhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AHLiT9b/PMzSSzzXqgJkKu1TKcDmNiDACdFUyes+hlL1DQ26H92j2t83cTFugUZ5R
	 r5ik294tcnJ54buErKItOiQPvBb5835bBDtY0sazKQC6txBG5u/14TvpUEAbMgzjky
	 ZjBHuHUVBEjaQZc/9FzkhUM/aUo9gqm4ayyS+Vmw=
From: Leonardo Bras <leo.bras@arm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Leonardo Bras <leo.bras@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Peter Maydell <peter.maydell@linaro.org>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvmarm@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v22 03/16] KVM: arm64: Manage GCS access and registers for guests
Date: Mon, 30 Nov 2026 16:49:24 +0000
Message-ID: <aw2pE1a1aIPOD4RY@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-arm64-gcs-v22-3-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org> <20261130-arm64-gcs-v22-3-80454edf47ea@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_084938_960339_4856690D 
X-CRM114-Status: GOOD (  12.75  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:35:44PM +0000, Mark Brown wrote:
> GCS introduces a number of system registers, on systems with GCS we need
> to context switch them and expose them to VMMs to allow guests to use
> GCS, including forwarding of traps for the EL2 registers with nested
> guests.
> 
> Since the effects of GCSCR_ELx.EXLOCKEN are not controlled by
> HCRX_EL2.GCSEn we always load GCSCR_EL1 for guests, even if they are not
> using GCS.
> 
> In order to allow guests to use GCS we also need to configure
> HCRX_EL2.GCSEn, if this is not set GCS instructions will be noops and
> CHKFEAT will report GCS as disabled.
> 
> Signed-off-by: Mark Brown <broonie@kernel.org>


As per [1], feel free to add my R-b.

Thx,
Leo

[1]https://lore.kernel.org/all/aphSYqKrgUq5Qycu@LeoBrasDK/

