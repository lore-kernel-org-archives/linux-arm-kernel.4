Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A11606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 03:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MZOyk6RF;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=akQIv38r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BNAR52hsV9lYYaUQPnCBOOGpZWYQU6+HCMGW4sztsFc=; b=MZOyk6RFZnikOhxjU5uqU88Qpe
	NI6UM2e8vQDE+tsxrGiyZoMq0YiyLDQavDfJv+k4ZckkN8uVJbaYVLiPZ90ViJCKnoDzYJnHmrDLh
	Gi32Xuqf7nxfB6SZ5Ir94b5/JkbjdpEsDKKd5PWwQ2FIaM++uWhRnWa5xgBVZwVLdYlA05Y6J6Zf+
	7EXnI9jupRYV1yUTW/Tj2VlW/2+qzvVZIbExJKvvSx26E6OPZundgVdHJZcB99CPhpJDtBNvirwxG
	sRayEm+q4IGd7ETRZiO6aIFT2JRnkrJwlaEPUSn/aQYqeaPmRjr1e4B4sMpE4RSWjSv/tfTeuK6qo
	P7NkKU8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOxb-000000018Sv-31NJ;
	Fri, 18 Dec 2026 03:48:48 +0000
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOxP-000000018RF-42pe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 03:48:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797565709; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=BNAR52hsV9lYYaUQPnCBOOGpZWYQU6+HCMGW4sztsFc=;
	b=akQIv38r20MRsjuDlmzmVyeWWtvovIhMeROKyq6Mj4lrzpHHwBMICifTYf8PXq5uPd3BUJaQtXT9oK9pQEgweM1PuuRnrz17OgEv27VIZGOKhPfaGYRZvOSaqBOS6eyrdNKo+0xNgKStIyIUqSGecCYMpaNj0qtpZaKezUNVoXQ=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHdCWbw_1797565696;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdCWbw_1797565696 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 11:48:26 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm_mpam: Clean up monitor after CSU NRDY probe
Date: Fri, 18 Dec 2026 11:48:14 +0800
Message-ID: <20261218034814.71152-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_194836_746709_A144BA96 
X-CRM114-Status: GOOD (  11.92  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mpam_ris_hw_probe_csu_nrdy() selects monitor 0, changes its filter and
enables it to test whether NRDY is hardware managed.  The monitor is left
enabled with the probe filter after a successful probe, and MMIO errors
after the enable write can also return without cleanup.

A later real read can otherwise encounter the leftover configuration and
NRDY state instead of starting from a clean monitor configuration.

Clear the filter and disable the monitor on every exit after the enable
write.  Preserve the original MMIO error or the hardware-managed result.
Also clarify that only hardware-managed NRDY requires the firmware timeout.

Qoder, an AI coding assistant, helped identify and validate the probe
cleanup.  The source-derived checks are not runtime or hardware validation.
Cleanup is best-effort and preserves any original MMIO error.

Fixes: ccad6001be5c38426ccf45790c411467ad3c03c6 ("arm_mpam: Improve check for whether or not NRDY is hardware managed")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/resctrl/mpam_devices.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d67..61f2e853c55e 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -928,29 +928,35 @@ static int mpam_ris_hw_probe_csu_nrdy(struct mpam_msc_ris *ris)
 		return ret;
 	ret = mpam_write_monsel_reg(msc, CFG_CSU_CTL, ctl_val);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 
 	ret = _mpam_write_monsel_reg(msc, MSMON_CSU, MSMON___NRDY);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	ret = _mpam_read_monsel_reg(msc, MSMON_CSU, &now);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	can_set = now & MSMON___NRDY;
 
 	ret = _mpam_write_monsel_reg(msc, MSMON_CSU, 0);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	/* Configuration change to try and coax hardware into setting nrdy */
 	ret = mpam_write_monsel_reg(msc, CFG_CSU_FLT, 0x1);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	ret = _mpam_read_monsel_reg(msc, MSMON_CSU, &now);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	can_clear = !(now & MSMON___NRDY);
+	ret = (!can_set || !can_clear);
+
+out_cleanup:
+	/* Do not leave the probe monitor enabled with a stale filter. */
+	mpam_write_monsel_reg(msc, CFG_CSU_FLT, 0);
+	mpam_write_monsel_reg(msc, CFG_CSU_CTL, 0);
 
-	return (!can_set || !can_clear);
+	return ret;
 }
 
 static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
@@ -1096,8 +1102,8 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 				hw_managed = err;
 
 				/*
-				 * Accept the missing firmware property if NRDY appears
-				 * un-implemented.
+				 * A missing NRDY timeout is an error only when
+				 * NRDY is hardware managed.
 				 */
 				if (fw_has_nrdy_err && hw_managed)
 					dev_err_once(dev, "Counters are not usable because not-ready timeout was not provided by firmware.");
-- 
2.47.3


