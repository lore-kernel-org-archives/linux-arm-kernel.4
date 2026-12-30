Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF322606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uq6y9/dd;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=UmRbqwIO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k0doL7937KMEc3WVIsXknTsJrMFQITESqLjQPYfdAc0=; b=uq6y9/ddxVh+BH
	ykvqlQp5KRhFbyySt7DoJ7kMROCMX/L0NMX6d5fFJlBN2GnRCwKlvnho+MrTwyS6BAbIs1JWjsF84
	Fnla1+04fu9gvC1OFPTnZM/X8mH6Nn3bHh15HXtcpy4sAMXBsyEnGoF64R8mFNM+K+feLGSCpXPHb
	qTt5iKVSpuVS+lPA0NPKmm3UPbzabToVCyEkfeoC1+lnuEuRudH++pPFk9NlasSP1IK1mf+Pv3V/x
	C1VkHiiAXXIf1UymmoJcT6bvnIFiD5I/2L6qPSO/JRgQQppLRcAAIbJNavqp7OuocUz8YCWnu69QJ
	mBOSDhwFMfAUpXMwGhiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijCE-00000004vQd-3xc7;
	Wed, 30 Dec 2026 02:13:46 +0000
Received: from mail.lucidmail.xyz ([78.46.175.68])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijCC-00000004vQ6-0sq6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 02:13:45 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2E4361780A7;
	Wed, 30 Dec 2026 03:13:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798596821; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=k0doL7937KMEc3WVIsXknTsJrMFQITESqLjQPYfdAc0=;
	b=UmRbqwIOLtE4/iy7PujVnEvV/qJPoY6zlWfQcZrDIdExXV9HjMXkaLNGgvOyBQKg7Gjf8W
	0V+q3lOIKmB5yuw/xQYXjUYGQooZ4fu7u/tgYnu+TvmGriI89MNkUT1r/8NdKBmJ+a09fy
	apz8HzEW9MVG0zp7ohaclI6NMmcNC4JXeRwe5mDHfp/AnOiqvmLpAk2vMG9WgNWwA+RCh5
	iUILoeD4NTQv9m+sRDo0cTeCrIyt7ex25Hs1KQCBSmd3I/sndvI5ttlZCp7k8E+yRvKask
	4hkiKkGqOtX4LhbWJRtTAOlTocfuXwNJso3ZVKr64ClMPNvLPeY8FfUKhqG1qg==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: sashiko-bot@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Robin Murphy <robin.murphy@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	iommu@lists.linux.dev
Subject: Re: [PATCH 2/2] iommu/sun50i: Restore the registers after system suspend
Date: Wed, 30 Dec 2026 03:13:39 +0100
Message-ID: <20261230021339.2115231-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292248@kernel.org>
References: <20261230015403.2105669-1-leow149@lucidmail.xyz> <20261230015403.2105669-3-leow149@lucidmail.xyz> <sashiko-outbox-292248@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_181344_401624_2A3C36F3 
X-CRM114-Status: UNSURE (   7.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:
> - [Medium] iommu/sun50i: double disable after failed resume_early in PM
>   callbacks
> - [Medium] iommu/sun50i: sun50i_iommu_irq() races with clock gate in
>   suspend_late
> - [Medium] iommu/sun50i: TLB flush callbacks access clock-gated IOMMU
>   during suspend
> - [Medium] iommu/sun50i: suspend_late disables translation while cedrus
>   still runs DMA

These are all valid. They come from turning the IOMMU off in suspend,
which isn't needed here.

For v2, I plan to leave it on and only write the registers again in
resume_noirq, like ipmmu-vmsa does. I still have to test that.

Please don't apply this one. Patch 1 is independent of it.

Leonard

