Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C24606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 13:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xvh9jZnO;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Cu+CFhMc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ewrRSW1FIvCIr6nFCyKoJceGKca4fhijlVsaa/kyxtE=; b=xvh9jZnOqig09G
	iN3aBp2LPKDrlKG3VzmL1nyrlDZIPN1usovVsZkbGflObf+IrK/LANJQlL8nN1CO3DXEoyXna9C1t
	QoOlYPJYHfrh7bsaJ0XnaF9PCA6v1XUdntRu7RFBLKqE/ZFxA1La5zfYx9uBBdbPbXcdcCyq7lpe7
	dQ69MbN6OjSEsRAapiOdQj+VY1Ju/vp4xy/MKMcGMEc8Wa6NbL+RgAdjMTjB2WbKQuE8UBGlHLdY4
	DPjS8EQ7LXHeEKT6QxqJLsq928UxFP1jXtcgSkSJDDrGtDDdzpvUyvyNMkz5SkC4R7tbFBfCAztrV
	qfZupC1ujHqL3xgMdyZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitHq-00000005fEl-279C;
	Wed, 30 Dec 2026 13:00:14 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitHf-00000005f8F-3SA4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 13:00:07 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c05c6ea;
	Wed, 30 Dec 2026 20:59:54 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ben.horgan@arm.com
Cc: james.morse@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	andriy.shevchenko@linux.intel.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v2] arm_mpam: Fix potential per-CPU memory leak on probe failure
Date: Wed, 30 Dec 2026 20:59:50 +0800
Message-ID: <20261230125950.1743306-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ff25b6b2-f11b-42ee-9ab9-ee997a8682ad@arm.com>
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn> <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com> <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com> <20261210124927.180571-1-liguangshuo@mail.sdu.edu.cn> <ff25b6b2-f11b-42ee-9ab9-ee997a8682ad@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c7091f4803a1kunme2847f039e7e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSE9NVk1NSE8fShkdGhodQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=Cu+CFhMcdnlUR3AAT+H0aUGGQLC25U5gV8k///fbwtlPsd+AS8MlkFq0UFU9AWkiFu3RO5Lw7nRZ3ZV4Io+QbGrHQGgjQys+c/eFSGtPJ3P146dEzgZt63/FP+htDK1jM1ihMrE5vT9qW0HJ6s2YoO2mcclKiTYnHgf6HU5QiHA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=ewrRSW1FIvCIr6nFCyKoJceGKca4fhijlVsaa/kyxtE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_050004_152610_2B7F23C0 
X-CRM114-Status: UNSURE (   8.11  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

On Mon, Dec 14, 2026 at 02:02:17PM +0000, Ben Horgan wrote:
> I think you could see if we can get [1] reverted and so can use devm_free_percpu() in the mpam_disable() case. This
> could be a two patch series, the revert and then the MPAM patch.
>
> [1] https://lore.kernel.org/all/20251111144104.910241-2-andriy.shevchenko@linux.intel.com/

Thanks for the suggestion.

I have sent v3 as a two-patch series (CC'ing Andy and the driver-core
maintainers): patch 1/2 reverts commit 4d24145a7833 to restore
devm_free_percpu(), and patch 2/2 switches __setup_ppi() to
devm_alloc_percpu() and calls devm_free_percpu() in mpam_msc_destroy()
(after mpam_unregister_irqs() frees any requested per-CPU IRQ in
mpam_disable()), while dropping Cc: stable.

Thanks,
Guangshuo

