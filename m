Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2150606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aKJ3rUN9;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eVP3drrg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=; b=aKJ3rUN9k0LfYZiRAKhoR5Wvn0
	zpmBwUs0ZD2VtQhUBU1uqulcvAocc+AKjZRBKeQB86EF1orWSEdbZzDc8cXgpk6hKs5iOxhpGlI50
	IpbEquITKpluYTT6GEM9Ukts5iKo++aAc6+vGadgO2LSRBuEDmkammq8Q1mFwTdOP3aRyQH/LKDi/
	0W9e776II5IB6aShkO7OZZ9vjDH5TBAqZTGbgRoT4AdDNDRucAQyGjUS7lU7mWDomPA0jSDMGeXWp
	jIG9ZUSWcs4TbdSDo1YXAPNihaapHCJ1Q/0dzTpesLG99HG3WMrbqJ+xxUQPRSZuiZl63BtTjP74Y
	ACvAkiTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMir-00000007j7H-2rcR;
	Tue, 01 Dec 2026 12:12:37 +0000
Received: from mail-ed1-x547.google.com ([2a00:1450:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMio-00000007j6A-2ZhU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:12:36 +0000
Received: by mail-ed1-x547.google.com with SMTP id 4fb4d7f45d1cf-6a5d57a8d51so5358208a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127150; x=1796731950; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=;
        b=eVP3drrg6T2z4+f+ehYIQHgf5xSRtTPXrbImZ7qCEPZy7WffpDhLFvYFYi2DqZ8Iiy
         rpgFHf/kB23ioglzUZh5x2PFjRsts7iGCiIMbMsDLi7ikUpAthg4pFBeX2iQxtz7bKUh
         /wADFCknEvYLHGCjUN1jSkGlU3qHpUsdahqEc8PEdeT4GDNDBfGLuXki11r77u69+au1
         S6yIXQtg2e5UCq2ZCgKHnWhEyMRBDk8vTUrd455rclNkS3hapkqzD9gcYcujhSenKRap
         j9icNixhSCTz+WbXECjiVis95YbkfNH1sbCkfrVcGoFPtVOoWFYMbOzVwbH1bV//H8Mx
         Xxlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127150; x=1796731950;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLkTvcd7RMyelBFgdS+Ay6X1UkWZhqonaPEtQfmBfBs=;
        b=WewxDjQ1pqRUz9rGItQPlC4BpPzyCxVvbGHAboLDryBH3I/fo/ak3Glnp/V1JhHHoO
         P6l9AsL4tsDds+rP2OcxTBRBP/IfenhzxkRJgDw694plYK4BYhhcmGSj8aqjpdRTRU/R
         0nAxDK20F0akFHiJ+DSwsyhlBn0KSP5Sgjj8lHLKP6w0v7z2rGj7JWVYslsT4AY9RDgG
         yBxWyntsjlCgg9kfmXabTtPtkiDR6iaka/rBbFjmQvEIhoX7vEziuudW0XqvtD6n1CcY
         yxNm3L0Vf+PXL1AtWCxh1n7uOlaw5qOoktuagfnXPYADhXke98uAnEeL8qi1nme7O6ms
         bO8Q==
X-Forwarded-Encrypted: i=1; AL+hErGVx2nmqhe6oIMG8O55zkfW64+zQs4M+0hBZIt0y6wdbyEzkTaEpzQ1ibdmkhWuwgjENzwiRgBocA1NPdzZPTNs@lists.infradead.org
X-Gm-Message-State: APuU4Z/th8rd4yjdUej3icYhfpv37xAXpw3YD0baVqDyWnFt9n3j5I8a
	ugZDILM+GWibGyhZmb1+ENIlVDZu9yPuNMp7MIWf0Cs8Eh0tCAaFcLdDTuGx8qMtRIayBETVhZv
	gZw==
X-Received: from ejgy9.prod.google.com ([2002:a17:906:bc9:b0:c2e:8823:1722])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:2445:b0:c51:257b:6c3e
 with SMTP id a640c23a62f3a-c513a84d6dbmr2352026666b.10.1796127149957; Tue, 01
 Dec 2026 04:12:29 -0800 (PST)
Date: Tue, 01 Dec 2026 13:11:49 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIW5DmsC/x3MMQqAMAxA0atIZgNtB0WvIg61JppBW1IRQXp3i
 +Mb/n8hkwplGJsXlG7JEs8K2zYQdn9uhLJWgzOus85YTKSMSeOFx0VomBceluC491CbpMTy/L9 pLuUDUXrbNl8AAAA=
X-Change-Id: 20261201-perf-prot-mte-0ffbf9bc2f7a
X-Mailer: b4 0.14.3
Message-ID: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
Subject: [PATCH 0/4] perf bench mem: Add support for PROT_MTE
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_041234_666102_63D7C548 
X-CRM114-Status: GOOD (  10.03  )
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

This series extend 'perf bench' to measure the overhead of mapping MTE
Tagged Memory to userspace, which is useful when evaluating the impact
of a change to page data and tag clearing within the kernel. It adds a
new --prot flag enabling callers to pass PROT_MTE during mmap().

Note that memcpy/memset are also taught about --prot as a side-effect.

As a result, users can reliably measure page tagging through e.g.

  perf bench mem mmap -f populate --prot write,mte -s 128MB

Tested with arm64 (GCC) and x86-64 (GCC and Clang) builds.

(Applies cleanly to perf-tools-next at commit 4a7008f739a3)

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (4):
      perf bench mem: Report why mmap() failed
      perf bench mem: Pass bench_params to bench_mmap()
      perf bench mem: Add --prot option
      perf bench mem: Support PROT_MTE on arm64

 tools/perf/Documentation/perf-bench.txt |  21 +++++
 tools/perf/bench/mem-functions.c        | 135 ++++++++++++++++++++++++----=
----
 2 files changed, 123 insertions(+), 33 deletions(-)
---
base-commit: 4a7008f739a30ee4c22d9f21af362a5128f2628d
change-id: 20261201-perf-prot-mte-0ffbf9bc2f7a

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


