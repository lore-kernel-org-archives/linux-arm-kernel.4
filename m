Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB55606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k5C+fB2I;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gBLT8gni
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RJlCqtePH4/yB+9rKwih8B7RNKOM9ZexOR9/4YZX/u8=; b=k5C+fB2IkbKghSlGNxI4R1Ie6B
	jk2OP0muOQdUJt3W1/z8WEs0eARJgrKUlT5dKHVajeTNtgrZoVL7r0UA7mgUXGh47xqhGjKcQNv5h
	SFnVX6sn7hQsBLh257hku1jEGj1/KJAgRQlT45zw8mSOeV4zme5r83lJ40sCp0PFneU4od1Q16Qzw
	W1Z2YWrdysB7OxQdEYs1mGGnq15ESTrkwiCBgIhWYhiMBwnq3cqcVrnN30DZXFSoyDL8jIyLGlMUx
	VVhxMn3VQWcMMySsFXylIncXyppr83KONu6qc5RaF7EWBCj/aWugZ9zGlRwa4IN8/IshWJokY+maT
	u6qmyj7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwk2-00000003knb-3Kmp;
	Mon, 30 Nov 2026 08:28:06 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwjy-00000003kg0-3z1e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:28:05 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567bfb2c9;
	Mon, 30 Nov 2026 16:27:51 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	t.figa@samsung.com,
	kgene.kim@samsung.com
Cc: alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	zhongqiu.han@oss.qualcomm.com
Subject: [PATCH v2 0/2] cpufreq: Add remove callbacks for s5pv210 and SPEAr
Date: Mon, 30 Nov 2026 16:27:49 +0800
Message-Id: <20261130082751.2183908-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22b914a2003a2kunm582e8b6043820d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaS00fVkpITEkaHx1NH0xOSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=gBLT8gnisJDRlR//Wl31HtAN0x67TfRbOh386elD07rEipqgvygLnCvHFJGpu3OUJeJLKaJCN/B+Ktrf4sXRUGCKHYkwmjGOWI1ku4pjTYMho3JnIPpOqLSN+EKmWmkJzyu3YqGN6HiZDQwx4DDLAYF5+Hp1wkOT0r8ZuXtU5fo=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=RJlCqtePH4/yB+9rKwih8B7RNKOM9ZexOR9/4YZX/u8=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_002803_217607_AA42A99E 
X-CRM114-Status: UNSURE (   6.55  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Clean up the cpufreq drivers and their resources when the S5PV210
and SPEAr platform devices are unbound.

Changes in v2:
- Rebase onto Viresh Kumar's cpufreq/arm/linux-next branch, as suggested
  by Zhongqiu Han.
- Drop S5PV210 probe-error changes already covered by 5850b6ad8f16
  ("cpufreq: s5pv210: Fix resource leaks on probe error paths").
- Keep the S5PV210 policy exit and platform removal cleanup.
- Leave the SPEAr patch unchanged.

Tian Xuechen (2):
  cpufreq: s5pv210: Release resources on platform removal
  cpufreq: spear: Add a platform remove callback

 drivers/cpufreq/s5pv210-cpufreq.c | 39 +++++++++++++++++++++++++------
 drivers/cpufreq/spear-cpufreq.c   |  8 +++++++
 2 files changed, 40 insertions(+), 7 deletions(-)


base-commit: 79ec5dc533d96b2bb56688e518dd2be520448d28

