Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C900606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cz4EWfOn;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Z/9uxSOJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xWqX6RH0aGZBnrkq9HNHj1+rs00amC7A+fmjs5ruKnM=; b=cz4EWfOnlFY95l/k6wXKzvpIXu
	6P5WHTmhiPnjJ949Vg1Q3nR7az/j+HJG2UBhKDProgqjh4r1xg2/asHjR53XlbSjUppXtTphtzkqf
	dw9U27BKaOwzkxaJVOQ41Q8rJSb4PZ6WL4ghLSesdhh5ITjS5sJ6VVGtGGbptrGXEngXz+qWcDbWM
	oHi9h56L2X3n031mtpUQKT/oxE32wJb/cxYPBeq2ldQabddcc+9rNIF0NSUjxgygFgK7NbBhN3vx6
	8jQbyBBbVmz+3eomfqZVzPk2Uph6HkI0NY11rtVcphHRTmu3c+78/P8VDWMxKVtt+K2HKsXNtpMDf
	fw4cBPGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvQ3-0000000A7VI-0aAz;
	Tue, 22 Dec 2026 08:40:27 +0000
Received: from out28-53.mail.aliyun.com ([115.124.28.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvPz-0000000A7SC-20Rz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:40:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928816; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xWqX6RH0aGZBnrkq9HNHj1+rs00amC7A+fmjs5ruKnM=;
	b=Z/9uxSOJ1q8J/D9nFHFrtxxoad5F5eH5cmVu5XS42EMEAIx+E2zxhgLltxS9nd4LDBwF7vuT4eeNLJrm8tKd0J3JPg9jX7GfPHetD3CeBdUlIJPApJxn27X79gsFfmhb2Ex3BMLZH/Vcbbyb+i9DS7k6hu9M/ALsdJSZrhG/hVk=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07949702|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00341263-0.00105182-0.995536;FP=12494479776297936591|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kTS8Ksz_1797928814;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTS8Ksz_1797928814 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:15 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] clk: scmi: check the parent indices reported by the firmware
Date: Tue, 22 Dec 2026 16:40:14 +0800
Message-ID: <20261222084014.895803-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_004023_720318_3E11EFA7 
X-CRM114-Status: GOOD (  10.26  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Each firmware-reported parent index is used as an index into hws[],
which has one entry per clock. An out-of-range parent makes the driver
read outside hws[] and store an invalid pointer.

Skip clocks whose parent list contains an out-of-range index.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 65a8a3dd3b95 ("clk: scmi: Add support for clock {set,get}_parent")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/clk/clk-scmi.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-scmi.c b/drivers/clk/clk-scmi.c
index 1903b4e8442d..120d16c850a9 100644
--- a/drivers/clk/clk-scmi.c
+++ b/drivers/clk/clk-scmi.c
@@ -433,9 +433,25 @@ static int scmi_clocks_probe(struct scmi_device *sdev)
 			if (!sclk->parent_data)
 				return -ENOMEM;
 
+			bool parents_ok = true;
+
 			for (int i = 0; i < sclk->info->num_parents; i++) {
-				sclk->parent_data[i].index = sclk->info->parents[i];
-				sclk->parent_data[i].hw = hws[sclk->info->parents[i]];
+				u32 parent = sclk->info->parents[i];
+
+				if (parent >= count) {
+					dev_err(dev, "invalid parent of clock %d\n", idx);
+					parents_ok = false;
+					break;
+				}
+
+				sclk->parent_data[i].index = parent;
+				sclk->parent_data[i].hw = hws[parent];
+			}
+
+			if (!parents_ok) {
+				devm_kfree(dev, sclk->parent_data);
+				hws[idx] = NULL;
+				continue;
 			}
 		}
 
-- 
2.50.1


