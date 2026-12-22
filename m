Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F869606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YZYlmOHt;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lUMOGeFv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RMGi2XbigAMU81+J+b4aWOT1JV1GHyTp5OaLJ9XPX/Q=; b=YZYlmOHtdx9VEhkbB+VD2f2OvG
	YhC3MZEilGO0sdPx1/OjkfowCmV/r7AL6ekEORD7Wc6dSX96EHV/6Ap1dl9ABLBLpyrSlUuAVaays
	ZMQqGak9PO7s2NCfzhiMUvv7otKHYUZPpTt0YKkavoNBbqbZv8M40QkRVCdR2Bd30wwnyX4T3DTJq
	w9f0ExMEDXnEQzF0NOSnRlGyUDVSSZ2qbQ3fI+cxovhh/8PxUMDqmYtfMXIh2NkaEbCbSD50taqla
	EZkSqiZviPvMsqfhJispS1Y6kbdnlXCpbu7xIcKmZxVUyxJ9+1TZSwkuh/NLDrFXzWj4U+8B7wmij
	Cr/CYOYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvQB-0000000A7Xk-10nC;
	Tue, 22 Dec 2026 08:40:35 +0000
Received: from out28-50.mail.aliyun.com ([115.124.28.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvQ2-0000000A7UF-2d4c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:40:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928823; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RMGi2XbigAMU81+J+b4aWOT1JV1GHyTp5OaLJ9XPX/Q=;
	b=lUMOGeFvJ2iqLB2VwwjU75j32ZMtwmHRD8r9O1VaDhd3lLRzYVLmM0C4E1fi+2WwunzoEgh9tmKhgbjfM4KutIDOMUMhmea4s6+Tl+f8luiUSp1tF3Vrn3ZB9A3dewb8Dcjl5E9qn2u3K/7AEf9C1D0uURH7knUJdqRym2KcvgY=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07731075|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00225422-0.00168377-0.996062;FP=10031617889775882106|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kTc3L.8_1797928821;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTc3L.8_1797928821 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:22 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Wolfram Sang <wsa@kernel.org>,
	M'boumba Cedric Madianga <cedric.madianga@gmail.com>,
	linux-i2c@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] i2c: stm32f7: reject an oversized SMBus block length
Date: Tue, 22 Dec 2026 16:40:21 +0800
Message-ID: <20261222084021.896686-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_004027_046377_13C95A20 
X-CRM114-Status: UNSURE (   8.08  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For SMBus block transfers the first received byte is written to the
NBYTES transfer counter without validation. The remote device controls
this byte; a value larger than I2C_SMBUS_BLOCK_MAX makes the controller
receive more bytes than the smbus_buf array (I2C_SMBUS_BLOCK_MAX + 3
bytes) can hold.

Discard the transfer when the reported count exceeds the SMBus limit.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: aeb068c57214 ("i2c: i2c-stm32f7: add driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/i2c/busses/i2c-stm32f7.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/i2c/busses/i2c-stm32f7.c b/drivers/i2c/busses/i2c-stm32f7.c
index 2e1cc6a92b81..c3b76efbc601 100644
--- a/drivers/i2c/busses/i2c-stm32f7.c
+++ b/drivers/i2c/busses/i2c-stm32f7.c
@@ -838,6 +838,12 @@ static void stm32f7_i2c_smbus_reload(struct stm32f7_i2c_dev *i2c_dev)
 	 */
 	val = f7_msg->buf - sizeof(u8);
 	f7_msg->count = *val;
+	if (f7_msg->count > I2C_SMBUS_BLOCK_MAX) {
+		dev_err(i2c_dev->dev, "Invalid block length %u\n", f7_msg->count);
+		f7_msg->count = 0;
+		return;
+	}
+
 	cr2 = readl_relaxed(i2c_dev->base + STM32F7_I2C_CR2);
 	cr2 &= ~(STM32F7_I2C_CR2_NBYTES_MASK | STM32F7_I2C_CR2_RELOAD);
 	cr2 |= STM32F7_I2C_CR2_NBYTES(f7_msg->count);
-- 
2.50.1


