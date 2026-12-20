Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1F8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oY+yrw0/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqFN7Wbx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uVdPPcPMK5lgLwFqdz2OlsY9peLs3D8PSvK7RM94InA=; b=oY+yrw0/2r85qiJt8CYg5yqiGe
	axb7dkqBSMPOdU6r88rYyI1JTl8rtoJr1eXkvLaAOiMdai2iplx7QFEK7lzHwQS19uSwyNP38WAw8
	MgbBZhruVmfoHMAvZuqfzsADednPfW+6xsOovdf2iVIWpKguZ3baTXkIhPt0xK4nQ8bJHp5CPFdR4
	jPC8VqRSiDYyHyhILDFdsdKK3oLwLYoEDnR8aAU2kdUmk/LRDHslOyOBrxlzB3pqNmnq2atCs5jUm
	gRyzdlSKaZESQ3MRdsgoaaZH7cGklAOCoJh4t+ifDhmDVTc+1vcwYsXckRwWCmcOByg+PLk49szKI
	dCrlTUpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPrh-00000006rXz-0PkR;
	Sun, 20 Dec 2026 22:58:53 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPre-00000006rXG-0Ihp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:58:51 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso379147a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 14:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807528; x=1798412328; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVdPPcPMK5lgLwFqdz2OlsY9peLs3D8PSvK7RM94InA=;
        b=KqFN7Wbxrleea9X4XDrcDj5w94u+csn7QNpLy57Qa9QUvDKtMpgmIb+JtWFrryWxsD
         NDRV9wji5r6OOVaglOJSy3WLo1P5HiaGcQYaNQbuQNGUgdzEhaHccadhDHOVtQsVm57M
         DC8qXJRCiM6y9ITNoFPfLutGtcqouImGDXEmthDeqRIooA+W9GJpOZMZRAEBWjUAvJGU
         H/tU3qFrX0b8YUAe3BkFw9tuK8KI+Z90q5fRbweEh5J98LbUkhpNktSpJxzz+6RgJplq
         Eo/Po9Q8iN4fJOlNNbJTLGM8cXN0zE0GfnbW/ajs1uXb+oLCbwfUmknURto8ncq9kjbT
         1X1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807528; x=1798412328;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVdPPcPMK5lgLwFqdz2OlsY9peLs3D8PSvK7RM94InA=;
        b=FaViYDzcOHkrtiWh2Aw3I4GvqnNs5KNXFe0YWgts8DFjKyQQNbkn4L/kYaXZlg6flD
         SmoQbjU1hkQq3rN1hhvojXsNCiLi6k8BNWRaU2hRozTWJphlVcKW7rI4PF5RYeUU3gSk
         G2PaPV8QcRoQ8R7U9sxwu6eLmMSzy7i2jU56K4kStdzCcWcDhOhuVPfTfv8AuxjKv2Oj
         L45DlAfWpXjiISsaCJ4FcR8XpRoXQ2nPl8T0Kk0DttEdXlLZtGkoqU/gKqFkosNVmFg8
         jyOBrxKtbx5qeMdJlza1ubWvGv6MyPvJ3uq37+3MsC5B/lZdhml0NOrPbbcZZ0FhKE7K
         eeYQ==
X-Gm-Message-State: AB4q+uHdvqlA6kpo/fmCk2QWnOEg+QlHtcX4Wn5h6XsOuqkoneQSE3QK
	9n9225Dva4nzMwA5jSpR+uY1qbb3lCldPmb6BpcySsXy9r3ae0Sph3Rw
X-Gm-Gg: AZFdTZfJPXzcg7GavFKqC3ngI66KWZbSGyMCtHv1+FJfaRURYtS+njU1f/EpfMd+4vI
	5x2CrjNk2zEwQz3b9qY7pbvyo5Hu0mj6fXOIYu9iAfwTLckinTzQ+pt9Vu3tAvXgJbNlr66ewm8
	lTj+JUs2qTXnNW8uJKth2U68B5vbU5nlWUFULLzSDWlVciMeLshytBtrK3fBKLOgY93ql/ZVkrR
	ladB5XXWrP/kz04QGd5eoHAXp7UItZEqoafJVXYTCYFrqOMfBGayc/sYa28CzVd1aMXBQRXkCXU
	8Nzr1WzuJyeRUPdr3yf4KLs6J8Hg1y+8L9iEwZevD5D3AxgCKqE1MEewZGe0RMnPsIOLGZIk++7
	RLV7dklP8WnSQJ2DzPmmiT+bws6FYU5WmQWECIU3OItOMWT2osljclvbjxjeSDXhJc3XO2e7uXT
	p69u7fWoKPGaCThcorhO9NVk/xNFukmGj96noNS1UiYvEavCmLkriJPFFDOsNN/0mmmYk0kj2Fp
	N2CGLjBsHduRXSoWbYPblGubNzQuC7WjpniZ9vNP7QsXx86WvE6PH4Lf+YwZwR5BNv1klW8cI+1
	YTx1f7mamWo1ukKAM6NG/OTv2AF01TUcneeTEshBODfrLrJ4QetBOIcqZc9qXCFyok9nnz+IYZ3
	c3OQD46MfQZo9zPBVbaiEndIKIsQAxpEzOAC5JB9IkwrXSN9xN/cTAnTmh12PWdh9Rzd9j4snN3
	QbyStd8dBQ4NKkAUEnPOizmgtoFdYs2pSgiSs4bDwY2E/Q0/MjBIomWz9QplQ=
X-Received: by 2002:a17:90b:3c08:b0:3b9:bf9e:f62c with SMTP id 98e67ed59e1d1-3b9bf9ef66fmr3568899a91.11.1797807528455;
        Sun, 20 Dec 2026 14:58:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 0/4] clk: mvebu: fix error handling in the legacy clock drivers
Date: Sun, 20 Dec 2026 14:58:35 -0800
Message-ID: <20261220225839.275525-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_145850_147182_E970E3B9 
X-CRM114-Status: GOOD (  12.18  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These fix error handling in the mvebu CLK_OF_DECLARE() clock drivers,
found while reviewing them against the clk maintainers' review
guidelines.

Patch 1 stops the gating clock lookup from dereferencing the error
pointer of a gate that failed to register.

Patches 2 and 3 fix the Armada XP CPU clock provider. It is registered
with MAX_CPU clocks although only the possible CPUs have one, and its
error path frees clocks that are still registered.

Patch 4 guards the core divider and CPU clock .recalc_rate() callbacks
against a zero ratio field.

None of these paths are hit on working hardware: patches 1 and 3 only
change init failure paths, patch 2 a lookup that no in-tree consumer
makes, and patch 4 a register value the hardware does not use. The
series is compile-tested with W=1 (ARM, clang).

An AI coding assistant (Claude Code, Claude Opus 5.5) was used to
review the drivers, write the patches and draft the commit messages and
this cover letter.

Rosen Penev (4):
  clk: mvebu: skip unregistered gates in the gating clock lookup
  clk: mvebu: size the CPU clock provider by the possible CPUs
  clk: mvebu: unregister the CPU clocks before freeing them on error
  clk: mvebu: don't divide by a zero ratio in recalc_rate

 drivers/clk/mvebu/clk-corediv.c |  5 +++++
 drivers/clk/mvebu/clk-cpu.c     | 13 ++++++++++---
 drivers/clk/mvebu/common.c      |  9 +++++++--
 3 files changed, 22 insertions(+), 5 deletions(-)


base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
-- 
2.56.1


