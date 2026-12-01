Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D4E606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rMmS/cLV;
	dkim=pass (2048-bit key, unprotected) header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b=xcqF0f/7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EAoEsztsg8fJi9qHua9DH8cSzZYLBtVHW8U2VXyyh+w=; b=rMmS/cLVB05/hh+iX+5dDPZXsO
	dqWrYXfg3NDFPse3WKcYjZ/FABCUWOc8bJnqk3JUbi4LWiZK5XrbnMZwBmRkvvSq5SOV/XTSSfKPF
	teIAXe9VvaMDK0SUXXBTBsGfnMuLkQTo0/aVVvE98KHLWaqFpYkgFRzWXGsqgQwvi0AEOy1bjsECt
	kjThC96aoecx9zpEuRMsZXg01JV3nQOfhJUd3Sg2ZzYk3Ac4erbbyvySP/Ztmx2gvCkd+UBYitj9g
	WotgGGhjLFOBbqal9OienWvcXAID1VuXJhMfpIwR0knLs1hgiDg2ZfvIPmMSlXIcLuLfqkTo13Hk+
	OS6t4I7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGHE-00000006i1B-2av1;
	Tue, 01 Dec 2026 05:19:40 +0000
Received: from mo-csw1802.securemx.jp ([210.130.202.152] helo=mo-csw.securemx.jp)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGHA-00000006i0N-43H5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:19:39 +0000
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:Cc:
	Subject:Date:Message-Id;i=nobuhiro.iwamatsu.x90@mail.toshiba;s=key2.smx;t=
	1796102364;x=1797311964;bh=o5frGZ9vaT8C5duzd3ZUuNVmJ5OKLUANMU6+urZQWD4=;b=xcq
	F0f/7p3WPgFbVtBk9cPmoVY/uTZanS8/yLXX0+tUx+KWtAdxEhirkl0UJn527uyTu+OPHAZDbcc4y
	VxJ23mojYos2wzaZ9P4N6e6PMXAerFpzarUlgc8lFjA9LvrSSLU4ktT5oxbdWzGJiv+EBFb88py7V
	aYtvyZquOh9gZ8JnCDdgClIkzl/Yi13ozxMWx5lXhhGpMzmyxmXfapZBkjNnwQ6eb7yO6tffegAqv
	SkgvvRVOBKPITVC7XTn45yzJtpUNVODdh+st6c6TqyoCSthj6U8iPRU7qUsapQGF09fopeGRXzb1/
	HK8/vs72zVUyKHLc79KuiFB8p7YLE4w==;
Received: by mo-csw.securemx.jp (mx-mo-csw1802) id 6B15JOPU3513146; Tue, 1 Dec 2026 14:19:24 +0900
X-Iguazu-Qid: 2yAb6Z6JvyPrOFyqIC
X-Iguazu-QSIG: v=2; s=1; t=1796102364; q=2yAb6Z6JvyPrOFyqIC; m=ACqs8XUi4eQB022DL1QKFSIfg8tLyLIjK/zTMYip7TI=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jdq234sMLz1xnh; Tue,  1 Dec 2026 14:19:23 +0900 (JST)
From: Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>
To: soc@kernel.org
Cc: yuji.ishikawa.x51@mail.toshiba, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Visconti5 SoC Changes for v7.5
Date: Tue,  1 Dec 2026 14:19:16 +0900
X-TSB-HOP2: ON
Message-Id: <1796102356-17768-1-git-send-email-nobuhiro.iwamatsu.x90@mail.toshiba>
X-Mailer: git-send-email 2.7.4
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_211937_755134_A6252962 
X-CRM114-Status: UNSURE (   5.77  )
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/iwamatsu/linux-visconti.git tags/visconti-soc-7.5

for you to fetch changes up to e48f3be8dfd425fa431439758bc32b5145e2d9db:

  MAINTAINERS: Change ARM Visconti5 architecture maintenance status to Orphan (2026-12-01 13:59:38 +0900)

----------------------------------------------------------------
Visconti SoC Changes for v7.5

- Change ARM Visconti5 architecture maintenance status to Orphan

----------------------------------------------------------------
Nobuhiro Iwamatsu (1):
      MAINTAINERS: Change ARM Visconti5 architecture maintenance status to Orphan

 MAINTAINERS | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)


