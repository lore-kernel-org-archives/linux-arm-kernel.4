Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22711606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mMtalHdd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ikdqmVeH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jeE5xu6qS2qaZmMzkwBzdcW4LVwAMUhrCkndGWv77PE=; b=mMtalHdd6jQ9Rx4S0fc4AYHYAX
	bXdFS0YSRPCtl3qZ/9VJtwaHePMv6WsEMjMXVyxbaTOPaCin14KdeWwhyA3YfjNty7DbDjQGDQgUV
	mbIDMFVs0uDGjIUiT/YQjyka6rtIK5m5/6MeLifRMCnNv8in0gqJPaJ09hCUgZicv5LukoVXhyunN
	s0rj4mzl1OHdebpGMXwdsit6jjArdgQIJh9kLVBxXGDF0JDjKuPHqrlvPOYsSNPJqqqo+dsvRLUzc
	Czx6MwxAMpZV1SBbQb+2Ys6cLLdxPcK02cUWi9L6Nqqchp9K4GudVbknxDpaHJwbYC3R0NHXu5g2r
	H9XZ9wYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPBL-00000008QsZ-0qQN;
	Tue, 01 Dec 2026 14:50:11 +0000
Received: from mail-lj1-x247.google.com ([2a00:1450:4864:20::247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPBG-00000008QqV-1y7A
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:50:08 +0000
Received: by mail-lj1-x247.google.com with SMTP id 38308e7fff4ca-3ae0c42947aso11727821fa.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 06:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136602; x=1796741402; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jeE5xu6qS2qaZmMzkwBzdcW4LVwAMUhrCkndGWv77PE=;
        b=ikdqmVeHOYmPCd4ourBfgzB0exK7Q9V9/3Y/uPgCjTspl3ile6naK+zim1ufRH/A1J
         FXNXN9rlm5f6yphBAZvRkD2RVu/gsaVyEhrRCyfvl+ljs+v5/tPup1D8WIvZ7XL98i6I
         6vn4Y2pQOZlzhwZs0ERio3armLztI9erkU3EBRZLzwwjMUyiHndsjIUOpfbNJ7gdZ+Bq
         3ltH/PdBhbBwdcruBbZKrEltDWM9yEA4lIJrukEGIVOoDLrHdJul6qNYHLATqshu/cNR
         HcSTQ4Cq6u/tBQ3rjAXLJ1k/tJcON5FrQw5WmYayxheE5W/E4Uzp6gHKtcUN7UYMiKyo
         ebyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136602; x=1796741402;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeE5xu6qS2qaZmMzkwBzdcW4LVwAMUhrCkndGWv77PE=;
        b=te/3qU4dLet36yOGg8gNWT7GqBnjrrWT98lGH78wPO6m+30/mcl91+iPwd2+v8ReSQ
         Lsq/PamZ5yTb3AUJAlJLW+uHGRdeOQjMGn12gBBncy0pZQoVoRm+OGaggS9meN8uuKlR
         4Y6DbrLE8g4fQknAOfxjm+J1zG2JYOTX97nyrfJGRKEUxrCYS9eyxJTtJ6l5MvWxjgKS
         MNFllEvjY5tiegEmhrJ68hYOCyc6ztMNxUryZEkrSiRhfktJH4NC4NEL9qyaIeRe7wGG
         t8vZrrLveb5AgZ7PGozpYIkqnj/aaezjfYrxM9+dLT+dDnWIhCppLaeevsq+Kbez6g6r
         E3HQ==
X-Forwarded-Encrypted: i=1; AL+hErEtTwF/sPShuo3679PqlRrkJf6T9MBDZ+/qQq8V6xrFeHoCJ7XQnmJcgGfOOBVXdbChuDT6CPHbAS4eXO9PlpF2@lists.infradead.org
X-Gm-Message-State: APuU4Z88Er8+g6i5E5szw8ukB8xSOXDbPd3VGgxpsaTM8hawT7T/6baO
	Jz0HdcuU4o08TvGYEKdz7HtJw1hjzoJwZdm4dZegPhFRxKmFo0hhQ7XwZOATPc513YfHHO8Ynrg
	u3Q==
X-Received: from ljhx17.prod.google.com ([2002:a2e:8811:0:b0:3ab:4a7c:7a5a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:651c:31d4:b0:3a8:bd3d:546d
 with SMTP id 38308e7fff4ca-3ae7f996d37mr101354321fa.5.1796136601995; Tue, 01
 Dec 2026 06:50:01 -0800 (PST)
Date: Tue, 01 Dec 2026 15:49:16 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAGzeDmsC/x2MQQqAIBAAvyJ7Tmglo/pKdFhyrT1kohFB+Pek4
 wzMvJA5CWeY1AuJb8lyhgrYKFh3ChtrcZXBtKZHNKM+LtaRqqco2pvBksXOIzmoSUzs5fl381L KBz5Z6ZxeAAAA
X-Change-Id: 20261129-mte-page-api-f285a514f1ad
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
Subject: [PATCH 0/4] Expand MTE tagging API to multi-page and !0 tags
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_065006_530638_87C07452 
X-CRM114-Status: GOOD (  12.64  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on kvmarm/fixes, to avoid conflicts with Fuad's patches [1])

This series aims to provide an MTE page-tagging API which

1. supports non-zero tags, such that KASAN can reuse it (future series)
2. has built-in support for multi-page passes, for folios, (m)THP, ...

It achieves this as follows:

- patch 1 adds helpers for logical tags, used by later commits
- patch 2 decouples the page tagging API from mte.h, to address on-going
  pains of circular dependencies that header is very prone to
- patch 3 adds support for multi-page tagging with any tag value
- patch 4 adds separate functions for clearing the data along tagging

The new functions are named to fit in with existing kernel APIs and for
conciseness and clarity. A later series will make use of them and
introduce helpers for callers not dealing directly with void*, which is
most of them. That's moved out into a separate series so that the
bikeshedding doesn't delay other series (optimizations & integration
with KASAN).

Tested on v7.4-rc1 with [1]:
	git cherry-pick cbf47fe57a56 62b9e1f75a3c da9f24dc4336

[1]: https://lore.kernel.org/all/20261021110700.493315-1-fuad.tabba@linux.d=
ev

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (4):
      arm64: Introduce mte_tag_of()/mte_tagged() helpers
      arm64: Introduce <asm/mte-tagging.h>
      arm64: Introduce mte_tag_page[s]()
      arm64: Introduce mte_[tag_]clear_page[s]()

 arch/arm64/include/asm/mte-def.h     | 20 +++++++++++
 arch/arm64/include/asm/mte-kasan.h   |  4 +--
 arch/arm64/include/asm/mte-tagging.h | 67 ++++++++++++++++++++++++++++++++=
++++
 arch/arm64/include/asm/mte.h         |  5 ---
 arch/arm64/kernel/cpufeature.c       |  1 +
 arch/arm64/kernel/mte.c              |  1 +
 arch/arm64/kvm/guest.c               |  1 +
 arch/arm64/kvm/mmu.c                 |  1 +
 arch/arm64/lib/mte.S                 | 26 +++++++-------
 arch/arm64/mm/fault.c                |  3 +-
 arch/arm64/mm/proc.S                 |  8 ++---
 11 files changed, 111 insertions(+), 26 deletions(-)
---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261129-mte-page-api-f285a514f1ad

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


