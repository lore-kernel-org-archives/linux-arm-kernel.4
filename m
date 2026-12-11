Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC86B606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NSLiOoUq;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B1D34yuq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=M7ZKSW09ACIShEK/vdzkjmhhyFw/WqfV82bLk+KRmek=; b=NSLiOoUqL5/cTKROG0e7bDAVsv
	VxYAwWJkPTXv5LTfvaGQ+jcWdZbhyF7IQFEhqRu9hFL3gdu2oT6tGF6aP54NthhjGFPfnq2aDAUdp
	VPYcLkDVh14lfi8Nuw2BM14CUAWLS5qcfQlxUcNlexlx+4ICD3GDBs9dQcrUlXj7UZHtc1q+J/u4r
	oBRDRhCLL0O7ctV/hNtvPFO6CQHXCBa/N6tGsZOBlOcvVAuEhHEWQt5/dDaH+xDTWTD8+N+1rBE/L
	7sBc3zbpDLAQL5dH1ymlXwvA+pz9DkDjui/byCB0CRKjmmnpJ1o942LA8FlnEIn4iykzgNLk9S4DO
	pDOvTkgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LL-00000001RpR-2HhD;
	Fri, 11 Dec 2026 17:23:39 +0000
Received: from mail-pl1-x648.google.com ([2607:f8b0:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LI-00000001Ro6-42YO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:23:38 +0000
Received: by mail-pl1-x648.google.com with SMTP id d9443c01a7336-2f398eed127so15984945ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009815; x=1797614615; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7ZKSW09ACIShEK/vdzkjmhhyFw/WqfV82bLk+KRmek=;
        b=B1D34yuqoT4uiUMcamjFeZHRMpx9vxZACrP3TGe2Ct/B7l4QL/AD2yAgNd14z+tHgE
         RpdQ7VrxX81O+xPPnjIlHL8GQZwxVb6VjDYjVtkEvsqmJTX5Ue21xVspFq1T9MNt0MIv
         X9mEUBMr7Gfn20nk6P2ZYbq5ELVzOdaWQTv4Qtzy5tkULZxzBnPYHeoGIXHLpfAdDceJ
         Vp8u+T8L6dzlq3ZS+Z5RiflgzEjett92bt1sjfxcrVCBfS23j0hNht8J9oYt5n9NuK7B
         ssyQFvOHKwx1hy1bu3cm3daQQgTSwHTEKuipYzfLGjrdtMxUxgv+E9qNhBfNERy5Pgda
         fJFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009815; x=1797614615;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7ZKSW09ACIShEK/vdzkjmhhyFw/WqfV82bLk+KRmek=;
        b=NxdAzeXChNYA+lm6DTNBR5BerznOZOKehHgPg+6qfFma0lwyLr12QL1k/v8U0oG0IN
         /pMVSlkTISJrcvRkW5dE+eFeK0AHzhfwYQytodI2L1JuWUu010aq9jCl5M2i2lwTjfqC
         OkTXjwavzPlBidia0pf5TXtipm6c/AmnP5UI053GCNgbbid7710mbha/DS3LHqtQ4Rl2
         tc2uDx05prPP+ATKbiTcQnplNsqLhY8LMgsgW6MYCU273AjjGwnmjV2cuW4MdnMJGaFH
         /WSgcvXMpeSO4OPu9wDrcce1aNZGiHuy+vw+4JgWB/2t3eeae7t5vlcRMK7fiUKk1vEE
         Liew==
X-Forwarded-Encrypted: i=1; AL+hErEj5KNlp+GAFJWSLVIlafTek8Kk6g7Qw6YClmD3Q+KSwfK1gEa1exMhPRlurY+xPME5Vn7VgdnzdTOSBFr1K9Fw@lists.infradead.org
X-Gm-Message-State: AB4q+uFFdffnOpiNwv+GCHop2WOi6IVJDP07a1YhfBNBmgGT4GmBFn1B
	C992KxPi/EpNB3LqITnHRIN+NZZA7zcE3IZAzS7BqWGVp5lGXNcFA6TTbcq47p5lm1FXEPksSPd
	fc2hMTf6LdavYzZ4fIcvXgg==
X-Received: from pll17.prod.google.com ([2002:a17:902:c211:b0:2f4:e6:f52d])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c94d:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f47b9ff6c3mr36098755ad.43.1797009815232;
 Fri, 11 Dec 2026 09:23:35 -0800 (PST)
Date: Fri, 11 Dec 2026 17:23:30 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211172333.888319-1-ericchancf@google.com>
Subject: [PATCH v3 0/3] coresight: Add missing dev_pm_ops to AMBA drivers
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092337_002666_97730B29 
X-CRM114-Status: UNSURE (   9.22  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series hooks up the missing dev_pm_ops pointers on the TMC, CATU,
and ETM4x AMBA drivers. When these devices are probed via the AMBA bus,
the AMBA bus already disables/enables apb_pclk during runtime PM, but
atclk is left enabled because the AMBA drivers do not set .pm.

Changes since v2 [1]:
- Split into 3 separate patches (one per driver) to simplify stable
  backports (Leo Yan, James Clark).
- Updated Fixes tags to the corresponding "Support atclk" commits and
  focused commit messages on atclk, since the AMBA bus already manages
  apb_pclk (James Clark).
- Added James Clark's Reviewed-by to all 3 patches.
- Audited all remaining AMBA drivers under drivers/hwtracing/coresight/
  (Leo Yan): coresight-cpu-debug and coresight-tnoc only call
  coresight_get_enable_clocks(dev, &drvdata->pclk, NULL) (no atclk), and
  coresight_get_enable_clocks() skips pclk when dev_is_amba(dev), so
  their runtime PM callbacks would be no-ops on AMBA devices. All other
  AMBA drivers with atclk (etb10, etm3x, funnel, replicator, stm, tpiu)
  already set .pm.

[1] https://lore.kernel.org/all/20261211155614.730489-1-ericchancf@google.com/

Eric Chan (3):
  coresight: tmc: Add missing dev_pm_ops to AMBA driver
  coresight: catu: Add missing dev_pm_ops to AMBA driver
  coresight: etm4x: Add missing dev_pm_ops to AMBA driver

 drivers/hwtracing/coresight/coresight-catu.c  | 21 +++++++++--------
 .../coresight/coresight-etm4x-core.c          | 21 +++++++++--------
 .../hwtracing/coresight/coresight-tmc-core.c  | 23 ++++++++++---------
 3 files changed, 34 insertions(+), 31 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


