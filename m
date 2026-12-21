Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98137606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FscQuxY+;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FNMxXTmD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HTyN+JYXjkWNW0MzOdJGx2y1vZkFgPQz7B7WMKxzTks=; b=FscQuxY+1OkdUm780Vy4ob0CSW
	9XVifVbwV9e3nGOErri528jFimZSkA2uYTIUr3bqjsR3eZXhTphHnEJfzdxJXYqG73YX7V+Kf3DxF
	NwgvKc1dKuO0AuvC/kjF5laFHs59pc30rZFDLKH0Tb9ccsGupOFM9bDP3OJruqvjtkMzkICD+18R4
	7C9QfV5m11WQtx45LD84SxscQ98KyaJWDleTRonsuGMog8wnCVKm20Gb85hfXzfj7A8+c9gwc4ozV
	CR2EnyCvh3PK1R2HTALMRItOSE8rEcfjGYanHFZnQQ/PQ1WWsyEMcTPgxayZad0xPFSbJzwt+hsty
	BtNUqgbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkmn-00000009E8U-0axo;
	Mon, 21 Dec 2026 21:19:13 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkmk-00000009E7y-0T5f
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:19:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887950; x=1829423950;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HTyN+JYXjkWNW0MzOdJGx2y1vZkFgPQz7B7WMKxzTks=;
  b=FNMxXTmDGDfrFLo2K5d/d/AJXAbnH4A7oABT+QgDjp4KmgG/GJJPEGoW
   hNZzHBjKhebOquW7BOseSR+te7N2laLt8zcqOdrq/hWFKVY16NxkMZb6e
   s56ermrc+wgpGKdtKNntWvumMfL3GtqucEvJLFFxsiTtMoMRG8y0jrXOI
   bunaKEWg3bdkuenqEf39KmQekdoitGORpPjUQMBsWUIQ6ylPkpinTvTtH
   wfIsRXiQXOFC+ywD/39Un8yaREc2a8iNhE10ZNHBoYP9lA+YXaKUc0e0x
   Diaj2XUcRBVrUtjozzmrvOCicsdY1nk+AkRWrb/bt2hz05TQv7Luxf897
   Q==;
X-CSE-ConnectionGUID: o8nuhtXITwqeFpKW4xYxyw==
X-CSE-MsgGUID: CL/zR81GRQ+kFjJtVGMkzA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982438"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982438"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:08 -0800
X-CSE-ConnectionGUID: vUV3KmeMTvaKxhKpN5MCuw==
X-CSE-MsgGUID: OIz/fx7MS2CNN4DBNKPtDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808602"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:06 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	maciej.lawniczak@intel.com,
	Dawid Glazik <dawid.glazik@linux.intel.com>
Subject: [PATCH 0/3] ARM: dts: aspeed: jncrp: Add LEDs, KVM and BIOS flash
Date: Mon, 21 Dec 2026 23:09:25 +0100
Message-ID: <cover.1797890769.git.dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_131910_193619_952E1DD5 
X-CRM114-Status: UNSURE (   6.20  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.1 (-----)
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series extends the Intel JNCRP BMC device tree with the front
panel LEDs, the video engine and USB virtual hub used for KVM over IP,
and the host BIOS SPI flash on SPI1.

Dawid Glazik (3):
  ARM: dts: aspeed: jncrp: Add front panel LEDs
  ARM: dts: aspeed: jncrp: Enable video engine and USB virtual hub
  ARM: dts: aspeed: jncrp: Add host BIOS SPI flash

 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)


base-commit: 5b5aef54019395591f2dd98b2fd60c947b8840b1
-- 
2.43.0


