Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D13606A332
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uO+h4LVD;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wLw3/szE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iDfsvVOKH+R5eo7NcIHY14G0xrjplB8gA9iNDUODrBo=; b=uO+h4LVDmGQz92jtOFye4Ru1a9
	ePyf1PolhCmsxlO6feCPg9BCIVSZkyau07+yQJRNqjm8J3WwLTgw5MIvYK0g7cQKK+baHJ5a8bYyb
	YUVgi9jwP561krwgduSeAx5+Zj45f/6uFSNvOct24wrltV9J9fFc9KkE//26/3QfnuprMYP+c70rK
	+hRvAzT90P91kPzQTQnIfBUDZDmSV3eIxWMhmZwFyb+/8S6gK6wCH/2BCe58DWk/2S8kXiA+MVDpc
	peZeV0//kXER65VxmH7T/dI7s2FaDszRM9FkdvVrkyiE2cgu2o7NPb9e7Q8Kb8hVsy1Sm5Z/AnY9A
	YwKtojSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOYe-00000009yhl-1GRy;
	Tue, 15 Dec 2026 09:10:52 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOYb-00000009yhP-1yBW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:10:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325849; x=1828861849;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=Rcq1wF6I7yIc51mhxKOKo5jb57o77YvUzeeP5eLs2y8=;
  b=wLw3/szEwYUZuPsehmjqAVOfpjasxf45g36f6ljT5IrAPnnYAqQXG0MX
   SP3Nd1RC7w7DzV+36siNhwL62T6MGDM3dNYTuo+gWT0dZJxeOeBbUGL0x
   fGTOW45QU9bipHtKRPby59BeyFTM7w7H4N86zG9z9o4q4qYi1fMzmFrqQ
   UeVewnr1OBdcfPY2fHfXwj22FtrIGD/IgPuYeQyRVhpFmEAYuvjbhqx7m
   Qa/j6sbGz5GT5iqxo1KaWHlTKAJVvORIskCev4AN0ppnkVDq8HrSFOgX7
   JFbrAdaCNB1H8Jy9rXzf1JFfUKLCnvbT/Nx8/Puc/fTJawGlAdSdIGE1Y
   g==;
X-CSE-ConnectionGUID: AqTtoJNvTsaE/IJi6TDp1g==
X-CSE-MsgGUID: sDod2xQPQPeb+17GCJJSDw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="68129963"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 02:10:48 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 02:10:47 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:10:45 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Subject: [PATCH net-next v3 00/10] net: sparx5: track FIB entries and trap
 them to the CPU
Date: Tue, 15 Dec 2026 10:10:01 +0100
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOkDIWsC/3XNTQqDMBQE4KtI1n0lPzZqV71H6SKJiT5aoyQSL
 OLdG6SLUnA5DPPNSqINaCO5FisJNmHE0ecgTgUxvfKdBWxzJpxyyTgtIU4qLBd4CXCoYQ7KPNF
 34KyWNW8bVdaO5PEUrMNlh+/E2xm8XWbyyE2PcR7De39MbO+/eHWEJwYUtK5Fq7VzDatvA5owm
 h6nsxmHnU38h2L0kOKZUlxWbaOFpFL9U9u2fQDQD1zuFQEAAA==
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_011049_575759_CF0DC3AF 
X-CRM114-Status: GOOD (  16.28  )
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the second series adding L3 unicast routing offload for IPv4 and
IPv6 to Sparx5 and LAN969x. This series adds the LPM VCAP, tracks every
route of the main and local tables, and gives each one an LPM rule that
traps to the CPU. The kernel still routes every frame, but the hardware
now holds a rule for every prefix it has room for, which the later
series turn into forwarding rules.

Every route gets a rule of its own because the LPM VCAP is one flat
table: a prefix without a rule is decided by whichever shorter rule
covers it. Once rules forward, a route the hardware cannot forward must
still trap rather than fall to a covering forwarding route. The one
exception is a route whose rule cannot be installed, for example when
the LPM VCAP is full. It is reported offload_failed and its traffic
falls to the covering rule, as with mlxsw.

Patch 1 fixes a latent bug in the VCAP rule move algorithm. LPM is the
first VCAP with rules of coprime size, and inserting or deleting such
rules desyncs the hardware and software addresses.

Patch 2 rate limits the error messages of a full VCAP, which with LPM
any route add can hit.

Patch 3 keeps the VCAP rule ids in an xarray. The LPM rules are
allocated from a workqueue without RTNL, where two allocations could get
the same id, and the old id scan made filling the LPM VCAP take minutes.

Patches 4-6 prepare the shared VCAP API. They add the LPM keysets and
actionsets to the autogenerated model, make actionset decoding aware of
type_id, which tells apart the two LPM actionsets of equal length, and
add vcap_val_add_rule() with LPM debugfs output.

Patch 7 adds the LPM VCAP implementation for sparx5 and lan969x.

Patch 8 registers the FIB notifier and tracks IPv4 and IPv6 FIB entries.

Patch 9 programs a trapping LPM rule for every tracked entry, and an
IPv6 link-local trap.

Patch 10 reports the trap and offload_failed flags of the routes.

The plan for series adding l3 routing offload:

  1: the routing registers and router legs, in net-next [1]
  2: track FIB entries and trap them to the CPU, with the LPM VCAP
     (this series)
  3: main and local table arbitration, FIB rule refusal and neighbour
     host routes
  4: forwarding through a single nexthop, ECMP and blackhole routes
  5: routes through nexthop objects

[1] https://lore.kernel.org/r/20261125-sparx5_l3_routing-v4-0-86a9bac28fcf@microchip.com

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v3:
- Patch 3: take PTR_ERR() out of KUNIT_EXPECT_EQ() in the id test,
  reported by coccicheck, and check the xarray slot itself where the
  test checks that an id is reserved or released.
- Patch 8: fix the tb_id comment.
- Link to v2: https://lore.kernel.org/r/20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a@microchip.com

Changes in v2:
- New patch 3, "net: microchip: vcap: index rule ids with an xarray".
  It reserves the rule id at allocation, so LPM rules allocated without
  RTNL can no longer get the id of a TC rule, and it replaces the id
  scan that made filling the LPM VCAP take minutes.
- Patch 1: describe the -ENOSPC of the append and the move path, moves
  to higher addresses and the placement of a front insert in the commit
  message.
- Patch 8: list the IPv6 exclusions in the header comment, and fix the
  APPEND comment.
- Patch 9: say IPv6 in the comment of the link-local trap.
- Link to v1: https://lore.kernel.org/r/20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com

---
Jens Emil Schulz Østergaard (10):
      net: microchip: vcap: fix rule move for rules of coprime size
      net: microchip: vcap: rate limit the messages of a full VCAP
      net: microchip: vcap: index rule ids with an xarray
      net: microchip: vcap: add lpm vcap to autogen vcap api
      net: microchip: vcap: make vcap actionset decoding type_id aware
      net: microchip: vcap: add vcap_val_add_rule() and LPM debugfs output
      net: sparx5: vcap: add lpm vcap implementation
      net: sparx5: track IPv4 and IPv6 FIB entries
      net: sparx5: trap tracked FIB entries to the CPU
      net: sparx5: report the offload state of trapped routes

 .../ethernet/microchip/lan966x/lan966x_vcap_impl.c |    2 +
 .../microchip/sparx5/lan969x/lan969x_vcap_ag_api.c |  367 ++++++-
 .../microchip/sparx5/lan969x/lan969x_vcap_impl.c   |   12 +
 .../net/ethernet/microchip/sparx5/sparx5_main.h    |   10 +
 .../net/ethernet/microchip/sparx5/sparx5_router.c  | 1098 +++++++++++++++++++-
 .../ethernet/microchip/sparx5/sparx5_tc_flower.c   |    7 +-
 .../ethernet/microchip/sparx5/sparx5_tc_matchall.c |   18 +
 .../ethernet/microchip/sparx5/sparx5_vcap_ag_api.c |  367 ++++++-
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.c   |   55 +-
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.h   |    5 +
 drivers/net/ethernet/microchip/vcap/vcap_ag_api.h  |   88 +-
 drivers/net/ethernet/microchip/vcap/vcap_api.c     |  320 +++---
 drivers/net/ethernet/microchip/vcap/vcap_api.h     |    6 +-
 .../net/ethernet/microchip/vcap/vcap_api_client.h  |    2 +
 .../net/ethernet/microchip/vcap/vcap_api_debugfs.c |   11 +-
 .../microchip/vcap/vcap_api_debugfs_kunit.c        |    1 +
 .../net/ethernet/microchip/vcap/vcap_api_kunit.c   |  143 ++-
 17 files changed, 2354 insertions(+), 158 deletions(-)
---
base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
change-id: 20261204-sparx5-l3-fib-tracking-feb682d9a48f

Best regards,
-- 
Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>


