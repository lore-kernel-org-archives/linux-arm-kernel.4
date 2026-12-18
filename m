Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B44B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 04:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cvSGxsTB;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Fej78Uh+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3+R2Tla21kc0FEq23a5cQf9bGu7YZcJ7DipjwuFRryg=; b=cvSGxsTBEZCk2O
	61xc3npBmBDp1aYYqFOD5UCghtTgYk6J1tllB2knkPDsF1Ht5N56P7GCzU3cmh8SRYf+cUb0xcDTd
	NCaXBVeOWS/gJW4NeADUsuAkNbQ9ef10OVuU9pcmU5wdqrs36Cv0GQmWoWwf445peAtqMkiToxesK
	FOYZSgiZyhTDCiOSylvTSKVLetMRbAKWi681DqtW9PUpRfSfK8yHuUzGXmtDEBz/kcDLHK+mIS9aQ
	SL8gsU7rKali3VIVCpojctPY9EoiCVh35HcPiWjoq7jgDN2BWl06GBT1Se/FVocD4iTjEXY2NAtFG
	7xNfSn+vCCMHP1j1PpTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePZa-00000001AjU-4AkZ;
	Fri, 18 Dec 2026 04:28:03 +0000
Received: from out162-62-58-211.mail.qq.com ([162.62.58.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePZX-00000001AiW-0sKz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 04:28:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797568072; bh=3+R2Tla21kc0FEq23a5cQf9bGu7YZcJ7DipjwuFRryg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fej78Uh+fUQcRsR8ZPpTQMssIhXMpch8z0Cbv2r1WGVrJUuiiqy5Ad2oC11iJAGcL
	 JbgUzwHT7OQ+1ONv06efsSPWuzrPvAPwAy4kH2VJa6qRdVduGwBsTxz+hkMxuC0fzI
	 uZYhoOp7nlX4BjW1JCOXnpXn6AoCAL/ngOu/gE/E=
Received: from LAPTOP-A8STVENV ([39.170.111.4])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 6EA25646; Fri, 18 Dec 2026 12:27:42 +0800
X-QQ-mid: xmsmtpt1797568070tyvzx6zlp
Message-ID: <tencent_2E9B326B974A9428C5B2BAE62D97A4FFAC06@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uz7eH7BcFZraCkBUrMYZoV6jDkY9vI9P1qNphnEHny3XoP5TOrq
	 fvqY7AhsL4BGkGPi4n1V0DXOSb6wGARXBIJ08E9ckjAArxndgbPfY7X58LY0DHfEGE29kSX+JylT
	 mNWf0u8TTmc81L4bhWT17DOsVQIv0mA0P0y/flfZc35eKkiQKIOluazFkRBshGqSgplJO33n3RN+
	 UDAonqxU+009ou3U7aPX37ZXN4M62KKcAuGcwRYRlS3KYd2V8S+LgcYfLnZV7m/q7XRb6eR3F3Lj
	 JJo0aQDwv7MvkF9CPuWRlkaAhucSg+UjZiO0eQNAwA6ZJMZSCiA0Vs0QBoY367bIzfjg37Io6aSY
	 tbJKLR+nwjKwMvbgOS1nGTWdhD0jkZ+cq2lg42AM1SIFd9BD/RhozWVBKJ45NkHbtUvTkfX9fuUC
	 pybI7ftTJVKgnIidf3SLZ4UOKSYS6bOaiCUClxsQr3E3Enoq8idjJDqC67hyZPMtbmlSWynp8Dc6
	 68sAza6vYOiLEptWME474eNasj7jToHn6FE7tAptiaARHFLuqquKZHS1KRy47vbIVXw6Gofr96La
	 lxBdchcXVH//QnahNPBMvMHd8teefmvqZrVAbm/fmBHp7j29R634UH12Y389PfrdBqHjO46jfqXk
	 O4lryG06ngVbzmfJ+cGAV9h2HJxh5/y6772RsJVOAyg6i+F3xlwQrsO6E2i+WkLi4c2+y9IQ5vcu
	 0P/cdFpi4iTWvDq/RYVWP+GE7sOFSrvvpj7qTUjFwONxrCumiQ5mO63TIy4ZqHBU0NYszv8MYBvU
	 iFvz1ZRgoXfol4jKvk/wSggFZRye8XFR0TnORrBcvG+xzpsW4s/erH/cvbyYjAe2wIq5oAxf1RB/
	 3dNzY7YMjK8ttaEw5jJls20nSuFhnd/s46cSiYFei5wYk2RBVKvS7PYsWyxbgNRntIMw4Xs2lBdE
	 Nc4staX0ArCtITcg6VWgLjPgzA75znIsmpTRe2mJFUZswrCCiqW/DXw9PYJKmSp6skzD58kWzIon
	 agcdwf1iQklUjfJRKJliIZH21xLrZ6uamHeWJWqcp4Ygi/Cn4R
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: horms@kernel.org,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 2/2] net: ti: icssg-prueth: unregister a fixed PHY if
 init fails
Date: Fri, 18 Dec 2026 12:27:40 +0800
X-OQ-MSGID: <20261218042740.1099-3-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261218042740.1099-1-2522445001@qq.com>
References: <20261218042740.1099-1-2522445001@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_202759_994230_17D4A645 
X-CRM114-Status: UNSURE (   9.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

of_phy_register_fixed_link() can succeed and a later step of=0D
prueth_netdev_init() can still fail. The error path freed the netdev=0D
but left the fixed PHY registered.=0D
=0D
Unregister it before dropping the node reference. This patch applies=0D
on top of the previous one.=0D
=0D
Found while reading the init error path. The issue was not triggered=0D
at runtime. The change was not tested on real hardware.=0D
=0D
Fixes: 128d5874c082 ("net: ti: icssg-prueth: Add ICSSG ethernet driver")=0D
Fixes: e654b85a693e ("net: ti: icssg-prueth: Add ICSSG Ethernet driver for =
AM65x SR1.0 platforms")=0D
Cc: stable@vger.kernel.org=0D
Signed-off-by: Yuwei Chen <2522445001@qq.com>=0D
---=0D
 drivers/net/ethernet/ti/icssg/icssg_prueth.c     | 2 ++=0D
 drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c | 2 ++=0D
 2 files changed, 4 insertions(+)=0D
=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/eth=
ernet/ti/icssg/icssg_prueth.c=0D
index f483535ba130..a1b2c3d4e5f6 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c=0D
@@ -1794,6 +1794,8 @@ static int prueth_netdev_init(struct prueth *prueth,=
=0D
 	return 0;=0D
 =0D
 free:=0D
+	if (of_phy_is_fixed_link(emac->phy_node))=0D
+		of_phy_deregister_fixed_link(emac->phy_node);=0D
 	of_node_put(emac->phy_node);=0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
 free_ndev:=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c b/drivers/net=
/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
index 1ea69cdfa36e..b2c3d4e5f607 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
@@ -880,6 +880,8 @@ static int prueth_netdev_init(struct prueth *prueth,=0D
 	return 0;=0D
 =0D
 free:=0D
+	if (of_phy_is_fixed_link(emac->phy_node))=0D
+		of_phy_deregister_fixed_link(emac->phy_node);=0D
 	of_node_put(emac->phy_node);=0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
 free_ndev:=0D
-- =0D
2.53.0.windows.2=0D


