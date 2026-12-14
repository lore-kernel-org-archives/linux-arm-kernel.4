Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A02606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QOTTqNcq;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YbketdiY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VAmsUOxA0sWC1EfxnYdqJ2wbsqOMM071LqvKBDFsfgQ=; b=QOTTqNcqQ412zX
	J09iQqh7tKfdnejpEaLyrKNiAkDSJImJmBuiPGB3HO1ma2iW0NzRhNTSXQMr7WGOKLxBaiUdYu99u
	6Uf/mWHVlMXoaKuv8VoyfB3QsBw7AFxyXssFsoN7FyztAhQ9PCW9D9AzmWnvEVuKe29abfip54WCa
	IB1GDbu0haphnOjIcAYrVhiUDHe0P3PUuqtnvploCriAZuqIApiWSaxOCyzDq3BIRul0bBkQKkMVK
	6IosHrPYx92dV9ovU4pD61MKtCIlcPwtgsepH53GzAFrc00YVjL8XsA3sfGbNePmTfjppE7UKCcb2
	nBT19PlNF+liYCxf/wAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczEy-00000006IKg-0iE5;
	Mon, 14 Dec 2026 06:08:52 +0000
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczEt-00000006IK5-3T2G
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:08:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797228519; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=VAmsUOxA0sWC1EfxnYdqJ2wbsqOMM071LqvKBDFsfgQ=;
	b=YbketdiYp86OPsyHKnSjPuhGvED6UYO6pYWxXUsglFw9bMWZfuLqxZZgxYwuL+RiCYh+svGoCwwSuMsCvVs+kY9wOPqYHz41+4hYcPkmnZG03qAOG8qJ8V/0KDgbZXqXmR5Qu0HUurqAi4xDG+z6wJBvFU4+3g7C3TWYG7I8Me0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XH5k2mN_1797228508;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XH5k2mN_1797228508 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 14:08:38 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: bwicaksono@nvidia.com
Cc: will@kernel.org,
	mark.rutland@arm.com,
	jonathan.cameron@huawei.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v3 7/8] perf: add NVIDIA Tegra410 C2C PMU
Date: Mon, 14 Dec 2026 14:08:26 +0800
Message-ID: <20261214060826.1564381-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260324012952.1923296-8-bwicaksono@nvidia.com>
References: <20260324012952.1923296-8-bwicaksono@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_220848_565420_F843B2D9 
X-CRM114-Status: UNSURE (   7.49  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Besar,

While reviewing the C2C counter definitions in current mainline, I found
an apparent overlap between IN_WR_REQ and OUT_STATUS:

#define C2C_IN_WR_REQ_CNTR 0x88c
#define C2C_OUT_STATUS     0x890

nv_c2c_pmu_read_counter() passes C2C_IN_WR_REQ_CNTR to
read_reg64_hilohi(), which reads the high dword from addr + 4. For
IN_WR_REQ, that is 0x890, which nv_c2c_pmu_check_status() also reads as
C2C_OUT_STATUS.

Could you please clarify the actual register layout?

1. Is IN_WR_REQ a 32-bit counter, unlike the other event counters?
2. If it is 64-bit, where is its high dword located?
3. Is the sharing of 0x890 with OUT_STATUS intentional, or is one of the
   offsets incorrect?

The adjacent event counters are spaced for 64-bit accesses, but IN_WR_REQ
has only four bytes before OUT_STATUS. Without the hardware register
specification, it is not clear whether the counter width or one of the
offsets should be changed.

I am not proposing an offset or width change without documentation. If
the specification cannot be shared, an authoritative confirmation of the
points above would also be helpful. Once the intended layout is clear,
I can help prepare a corresponding fix.

Thanks,
Jiangtian

