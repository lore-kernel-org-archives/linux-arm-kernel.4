Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB09D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxGeB/+9;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MHPpAQC8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cKWnrP+BW4eaHbm9PPCnOOLEcYcPTWYCDGXWEwi9CWU=; b=oxGeB/+9ylOpIAmk17KECFzT/o
	p7jH/lR83sLvN+K7+YmnJEEeZ9y0EFJ5AZAzqqgA1o9LEW8EvO+GSWfgK3EXqwj4OwWfXsQcB8ZiN
	2jSPbAiKP9pMXkM8Lv+iN6mkvvfw6S4Xlv6BTb5NSsb4bI/73rvN4LxmZHXMPhxGnsWTOjeDvtDsr
	2R0YXKDa2GD5CydcMEAkG4h7OogV2b7Il42cmQmeBuodq3vQxKlPa8NZPeue5D2RJPq5TPOUgUBG4
	ekE8PGGnntUpx0CmYRzO+OYn+i0zec50kszbEI9ESHsdDi1JqKchjax4U0Nr+5tKCvwj7he1beKG3
	JZ+rdVVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFQE-0000000992U-2ecD;
	Mon, 14 Dec 2026 23:25:34 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFQ9-0000000990X-420j
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:25:33 +0000
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id 207C320B716A;
	Mon, 14 Dec 2026 15:25:22 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 207C320B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797290722;
	bh=cKWnrP+BW4eaHbm9PPCnOOLEcYcPTWYCDGXWEwi9CWU=;
	h=From:Subject:Date:To:Cc:From;
	b=MHPpAQC8p3q4jEWhSzVKmVN1EmaiHYnANFlm9anAjOgrbNySDxT3ruq6ysOehNzoS
	 KZmeEAC3mxJVrk1MdGZ4Jlz1SD87M+p2f1jw8HZlrY58PMi/MVmBQLiq8UZvZXwvAA
	 DKBdRxCCC+ny30YQkAwI1QC4cbwA7S4WFv+7sXGg=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Subject: [PATCH v2 0/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Date: Mon, 14 Dec 2026 23:25:17 +0000
Message-Id: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN16IGsC/3WQTW7DIBCFrxKxLhYMxqZRVfUeVRYYDzWVMSlgK
 1HkuxfbWbbLT3rzfuZBEkaHiZxPDxJxccmFqQC8nIgZ9PSF1PWFCTBoOHBGh4XG5Ohwv2I0ehx
 pdh7DnClHa5TVsn5tgZTza0Trbrv15+XgNHffaPLm91RE/JlLZj5kxGNKes88n96OSFYzkEo0l
 VBSCg6UUx91HkL8GN003yrvTAwp2FyZ4N83304npAW8y2UJcGVB6UZKQKus0FxKKyxru1b2oDk
 KblnTk63j4FIO8b5/Y+F7pefw+v/hC6eMggLJJWO6xPxVjFzWdf0Fq6IxX24BAAA=
X-Change-ID: 20261210-hv-rsi-hypercall-timeout-1efc8fa54972
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Kameron Carr <kameroncarr@linux.microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797290727; l=1510;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=bMxS4Zu519Tk6a2gx7BXMOyCALbMf3SsAH98ybLIphQ=;
 b=R546r79BBRUvKPnMdj1yzgtbsW3D0GoaMRpzTpNspeu7fvtT3diacMWtZF8b4tASg6WouyOYC
 8Yfrnca4EQxBB1cRgaa/+QQJlnkLZISxfYE+g6yiBjc7IaY+l4DIAzb
X-Developer-Key: i=kameroncarr@linux.microsoft.com; a=ed25519;
 pk=koyQZrf1YWnqoNpw6BC3YdQv4sDWYNgQ+5NFCk56aQk=
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_152532_253945_14CF287A 
X-CRM114-Status: UNSURE (   7.34  )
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

On a CoCo VM, Hyper-V cannot transparently restart a long-running
hypercall, so it returns HV_STATUS_TIMEOUT and the guest must reissue
the hypercall. Mukesh's series [1] handled this for SEV-SNP and TDX
guests without a paravisor. This series handles the same scenario for
Arm CCA Realms, building off Mukesh's series.

Patch 1 consolidates every Realm hypercall through a single helper, and
patch 2 implements the timeout handling.

This patch was tested by booting a Realm on Cobalt 200. However, I did
not do anything to force a hypercall timeout.

[1] https://lore.kernel.org/linux-hyperv/20261204025836.3855312-1-mrathor@linux.microsoft.com/

---
Changes in v2:
- Add Signed-off-by
- Link to v1: https://patch.msgid.link/20261214-hv-rsi-hypercall-timeout-v1-0-28251500a552@linux.microsoft.com

---
Kameron Carr (2):
      arm64: hyperv: Use a single helper for all hypercalls in CCA Realms
      arm64: hyperv: Handle hypercall timeouts in CCA Realms

 arch/arm64/hyperv/hv_core.c | 61 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 15 deletions(-)
---
base-commit: 2218f28a6552ef8f3a155f3f07b75d2a1e31f06d
change-id: 20261210-hv-rsi-hypercall-timeout-1efc8fa54972
prerequisite-message-id: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
prerequisite-patch-id: 8cfcb23f4e7560bea0e98b6ee6b32c4e62a46cea
prerequisite-patch-id: 3acbf47bb139104070b89d0db3e33124cf5252f2
prerequisite-patch-id: 0f8bcedc2907a48c928e5dca78b2100eb9c96694


