Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417B9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KIJAhLcc;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=avBda6qT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VZtCypbJiRi6CjBcAfdkju0+UfOUqjtmWUvyo3O2Yh4=; b=KIJAhLccKLstRiDFAM72+VQEZr
	GhKToFyiS5WHRrF0/hfDyTyWPRALlK7nU95+53rVXZuSbNDrzxpoFB01GFI2t2Xchb1nyiegVpX6/
	8Kq/ZXOng/k7BoRCPKLrxEMrCVMvAeCMQnx3sSCb5MFKp8MIxYMIm7VG49q8oxFo9ioHCKsXBA3PI
	BYx/30CoQbcClRbLyP3dwMmobPD66ehYt4HLLSIxMJEfYBWpWjMe1bxf3KFpBqNTcz7CjmqcdVO0V
	pTMQYEg+C68SB+EQuKrN8fWy+9H/BE/cSnWEaIig8yfVZZNWPeErNNLQB2QNQMxmHfzBuT37Hq+NI
	7mgoEN/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ip-00000001XO6-1Jd8;
	Fri, 11 Dec 2026 17:47:55 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4in-00000001XNY-2RHT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:47:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 763231476;
	Fri, 11 Dec 2026 09:47:49 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B6A633F7B4;
	Fri, 11 Dec 2026 09:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797011272; bh=VZtCypbJiRi6CjBcAfdkju0+UfOUqjtmWUvyo3O2Yh4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=avBda6qTvc334c7BoIp2ky9dqM75Lui6CgDdEMI8VXi+Tov5IGcyNqSy4NlQccvp1
	 SqUBrac0tTGO8QPOmKhxcIVcjQlFLs4d0n68c+B5i9QYlughaE6pxgpimZUwPmwWRU
	 8btFsgOIQ4O6kjYzazR+vaUA60Rhr8xOs6UZARS4=
Date: Fri, 11 Dec 2026 17:47:49 +0000
From: Leo Yan <leo.yan@arm.com>
To: Eric Chan <ericchancf@google.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@linaro.org>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] coresight: Add missing dev_pm_ops to AMBA drivers
Message-ID: <20261211174749.GF7232@e132581.arm.com>
References: <20261211172333.888319-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211172333.888319-1-ericchancf@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094753_655108_50698A0A 
X-CRM114-Status: UNSURE (   8.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 05:23:30PM +0000, Eric Chan wrote:
> This series hooks up the missing dev_pm_ops pointers on the TMC, CATU,
> and ETM4x AMBA drivers. When these devices are probed via the AMBA bus,
> the AMBA bus already disables/enables apb_pclk during runtime PM, but
> atclk is left enabled because the AMBA drivers do not set .pm.

For the series:

Reviewed-by: Leo Yan <leo.yan@arm.com>

