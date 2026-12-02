Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4191B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NFnJBRYv;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rcs85sDJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XbmpBBN8JmTv/xdqNpIIHZ+El7cS9kE8MPtGgQPQzwY=; b=NFnJBRYv9tcickPjiQ2vOxWZ5F
	CsdIM3G+gfV24LYlf7zTO+5hWRj+Oj09AOAwZcZlTuGeL4GceMu5dTib5Qbo1oi+wGFgQ8w11KDj3
	kgQiodUSJ/tJl+SxD0HStHo3rN9rqVfyLGANehzekDcij4T/HUIc0Pl30P3InqzuruHS14cnMbLeU
	jEDPiDmFYvDlPDS+Tldc9jYlyl7BnzfgKVjohFuKUgzkMmp61dKb60WvpQmymowyoGeelJAVB+wh8
	yeOa1zuh3Wbl81XcvzdOUqR8/d3Cmu1pDE8x9OTeCFWwQ6S475BZvFTf9qkl4HagZo9swRMT47q9w
	GQML/gvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfpm-0000000Ag9F-3vts;
	Wed, 02 Dec 2026 08:37:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfpe-0000000Ag7W-0HK2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:37:02 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9188D1570;
	Wed,  2 Dec 2026 00:36:47 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2666C3F8C6;
	Wed,  2 Dec 2026 00:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796200610; bh=KGB5FcBhXA3AyAK9qL0/loYG4LKjgJz9sJ4hafyfmKc=;
	h=From:To:Cc:Subject:Date:From;
	b=Rcs85sDJMGP6nTnWRxuD8qMDqPY3CMFJEJkgGqiNHW7dvukM9dGU9YVSErRt+bc83
	 8y3joG1RnTOvRIlhA1N/6LoaMOOor0En0s1d0FqqnFE6rgYRvqVmbP32GI1HK4Xvxo
	 cEQbI5JZdTL8gRHq3dpBfm5UgfpQC1X+Cy/Q7stI=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@arm.com,
	cristian.marussi@arm.com,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v1 0/1] powercap: arm_scmi: Keep protocol ops private to each zone
Date: Wed,  2 Dec 2026 08:36:34 +0000
Message-Id: <20261202083635.619055-1-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_003654_347966_4F5513AE 
X-CRM114-Status: UNSURE (   7.01  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This patch addresses an SCMI bug reported by Sashiko. Global powercap ops
were at risk of being overwritten with an ERR_PTR value if a subsequent
zone failed during scmi_powercap_probe() in a multi-instance system.

This patch stores the pointer in each registered zone to avoid this issue.

Based on v7.4-rc3 and tested on a multi-instance scenario on an emulated
setup.

Philip Radford (1):
  powercap: arm_scmi: Keep protocol ops private to each zone

 drivers/powercap/arm_scmi_powercap.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

--
2.34.1


