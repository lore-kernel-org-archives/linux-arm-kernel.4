Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC90606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 02:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KE0V4kpT;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=d+mn2Yws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x4LF82IrghA9soEB/kFLDAm4i+4mAhbrMMydLHBLTO0=; b=KE0V4kpTWpzA/r0tK5DagwvuVm
	0lbnGza/g96UAasBe7mtnZFrQoDseV0ltMaF2J+5OUDVMbg/Vk9yO8M4c4QklTYijCuWKXuH2SOPo
	9bm3UFSiFI4WWybL+YIhgGpH/stw+dEZ3lt9HBCJcJVLhzQF/EDdWNaspz2+JH+3Fx+38YoGm5gcQ
	3/7FfX5vKWBtcgD8XQEemCZlwQOW0X7n2F7GEcg/rbNw6OK47xiE9PE5HzYYZFhXs+FLCjX5Zzh4E
	pnOZkQnbTdMjZTqA1DR3u0IZLj9UYmWaQSbZoFhxy3WWmbBLUKX815MH0RYWVE6Q/MBAFjyXAr3ef
	yBdVkP9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejqh-00000003uiK-3Mc5;
	Sat, 19 Dec 2026 02:07:03 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejqX-00000003uhQ-1N03
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 02:07:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797646126;
	bh=x4LF82IrghA9soEB/kFLDAm4i+4mAhbrMMydLHBLTO0=;
	h=Date:From:To:Cc:Subject:From;
	b=d+mn2Yws9nngJ3WX5KcCkKj5aQnrHD4l9iTdAxiDWb0Sj+RJrgcgla8wj8cp9aPxc
	 8/dp9rpYnbIwsAI30e5b52TZv6LVyk0scYWR1TaO8LK8LHnAqiiZLae8ijDwLs4zXt
	 XM94/1d6Jg8at8YjZ9/4Gu1Lz44QzgkYtHcDv1+inyloB1B8cfmg7pZJ75MVJKICmZ
	 ilfuheLlD0S3q/ull+c+M2O6/Q/qit3EpRsukp6R7m5Nz0fpalM/i+pQC6dsGOeDnv
	 xdDHDFHstsnRQ0lH8/cmZK0KvWl+bIl0yLGxraB1jy8JA18+v3j5qBmAGWG2E9xYel
	 B1US54xFb6Alg==
Date: Sat, 19 Dec 2026 10:06:43 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: soc@kernel.org, arm@kernel.org, soc@lists.linux.dev
Cc: Fugang Duan <fugang.duan@cixtech.com>,
	linux-arm-kernel@lists.infradead.org,
	cix-kernel-upstream@cixtech.com
Subject: [GIT PULL] CIX dts changes for v7.5-rc1
Message-ID: <20261219020643.GA1366139@gary-System-Product-Name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_180657_281138_3F198F0D 
X-CRM114-Status: UNSURE (   5.15  )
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/cixtech/linux-mainline.git tags/cix-dt-v7.5-rc1

for you to fetch changes up to 82301667a8a2937a15795542a16847546f0fe584:

  arm64: dts: cix: Add Sky1 DP PHY node (2026-12-19 09:38:25 +0800)

----------------------------------------------------------------
dt: add DP PHY node and fix PCIe RCSU addresses

----------------------------------------------------------------
Jianfeng Liu (1):
      arm64: dts: cix: sky1: fix RCSU strap/status reg of pcie_x2_rc node

Luo Liu (1):
      arm64: dts: cix: Add Sky1 DP PHY node

 arch/arm64/boot/dts/cix/sky1-orion-o6.dts |  4 ++++
 arch/arm64/boot/dts/cix/sky1.dtsi         | 14 ++++++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)

