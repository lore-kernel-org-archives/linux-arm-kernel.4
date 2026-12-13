Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFF0606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nu+la8jb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqGM9KqB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RDUCNEPGLZsiJ6EfktYBRPrCEq7YlyMHgjvTQvOeXyQ=; b=nu+la8jbAe+7WI
	DSixBA3EEZ+VWziwavGJVNHH0LaQeWYOV2wlN8zH4zislCz1zsG7R3QF2MPRg08pSBx8poE+kJZEw
	LLpjAHm/oGotQK/hIIKqQlZNnf4Y5aw8N/lLJDI5sNqG9fYHR0TfgJrifhLDmNYscrri3vOibVFNB
	6vvhesCcbmqB8JLnZ0fkkbKlJd7yS6wBQAeO8x/kVYBIj5hp+06kIKYX0HlRevmUu06RdkoTnHtEq
	PwWANdtcQ45nVzTa/6DVL+soBS2QhfXZaDb7BLEiBQJeUcOmfsc1ustCMq9XHMNXP3ZU8pU6aXeVn
	XHxKbqwS+n9K1Tp1uEKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq1d-00000005gJT-0IJv;
	Sun, 13 Dec 2026 20:18:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0U-00000005eeV-0JWh
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF75A416E0;
	Sun, 13 Dec 2026 20:17:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA101F0157E;
	Sun, 13 Dec 2026 20:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193037;
	bh=RDUCNEPGLZsiJ6EfktYBRPrCEq7YlyMHgjvTQvOeXyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MqGM9KqB/TUCE/iV5DKOSvk2zTzVFGHQtnnwn1z4Qw1OA4p8mBgqD6MTOuz3nRaUQ
	 doNE2bwzHWe8W727xsePjmautBTATefOgkS4YSh/lQBQCoJvqLSdTFDIMnXJCGSFd9
	 zgTX0WEeTFOMdl+koEJP3TExpzUhPEJXCcaP8kDYkEUeNcH28ri1cR2uYwya0mz62D
	 kA2xOceHcqlydWoY+xvMcgmsw68nFo2thjIgyfMOT8lIiyHRAt9X0svGnxfS8alExK
	 aSMTPahr9pq0IrgBHSEgqbC1mfVdCx89di2S8y+EKlJoqi+Ak+Zu/Gi3TCbwgFed8j
	 IG/4jQT5L3mFQ==
From: Will Deacon <will@kernel.org>
To: linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Zenghui Yu <yuzenghui@huawei.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	lpieralisi@kernel.org,
	guohanjun@huawei.com,
	sudeep.holla@kernel.org,
	rafael@kernel.org,
	lenb@kernel.org,
	wangzhigang17@huawei.com
Subject: Re: [PATCH v2] ACPI/IORT: Use the correct ITS node in iort_pmsi_get_msi_info()
Date: Sun, 13 Dec 2026 20:15:54 +0000
Message-ID: <179717465605.1234666.5206260292928632884.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201021048.568-1-yuzenghui@huawei.com>
References: <20261201021048.568-1-yuzenghui@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 10:10:48 +0800, Zenghui Yu wrote:
> The helper reads the ITS identifier from @node->node_data (the device's own
> IORT node) instead of the ITS node. The value contains random bits, so
> platform MSI setup can fail or program a wrong translate frame.
> 
> Use @parent->node_data, as iort_msi_xlate() already does.
> 
> 
> [...]

Applied to arm64 (for-next/acpi), thanks!

[1/1] ACPI/IORT: Use the correct ITS node in iort_pmsi_get_msi_info()
      https://git.kernel.org/arm64/c/2062fcd0acc2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

