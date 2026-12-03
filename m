Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE89606A681
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vyMrN+HC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZNQsW3NHwPQAHrWUyGGrIGPRYQF1Pz8Atf8Mg5AjVEY=; b=vyMrN+HC4u9Qv4
	pW+TKxczRi5/PUnXuCRNglCfTzky3cvuFGlSdz5kayaau0gpZZSxFauVfAI6YVPOzXzdzvGIQJZTg
	kEETmzFDRJj94RK3UPvcvhganRO+ke3lrvqtKklnByUr8KQL7s+sXQuul5pulpHVQSSwbUonGIclh
	4nqtlilr2xfDQEEDKDM/KNJBJirBcS0hLO+IRrwtF59cEcPDpBzO1S9OT2YljGQHOQBDYVGlYnQFG
	MVsHSh4FrpGge2WddaNDTtzhATTlH2DTVwY+JgujdsPPTvpOcQvWc0bifV52wtY0P17MRJi42kEOp
	8b28VzxCx+BIrr4XXwkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxM0-0000000DLq8-2rnU;
	Thu, 03 Dec 2026 03:19:28 +0000
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxLx-0000000DLp8-3UtG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:19:27 +0000
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3xpe63xBrLGhFAg--.17973S2;
	Thu, 03 Dec 2026 11:19:22 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Hari Prasath <gehariprasath@ti.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] soc: ti: knav_dma: remove debugfs file on teardown
Date: Thu,  3 Dec 2026 11:19:20 +0800
Message-ID: <20261203031920.50932-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <b47cd486-5f64-41b4-9cf1-2f6bbad523c9@ti.com>
References: <20260615091200.2373-1-pengpeng@iscas.ac.cn> <b47cd486-5f64-41b4-9cf1-2f6bbad523c9@ti.com>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: rQCowAC3xpe63xBrLGhFAg--.17973S2
X-Coremail-Antispam: 1UD129KBjvdXoWrKr4DZr48ZFWUXw4fAw17trb_yoWxZrXEk3
	yfAas7t34UGrs7Zw4xt3WUZFsakFZxCFy7X3WrAr9xKryfGFZFgFyDZryYgr47tay8Ar1Y
	yryrWrnrGr4xujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbx8FF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr
	1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j
	6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU6v3
	8UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_191926_426636_196F0FD7 
X-CRM114-Status: UNSURE (   6.89  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hari and Nishanth,

The file is created with debugfs_create_file(), not the unsafe
variant. The debugfs proxy takes a file-data reference around read();
removal waits for active protected accesses, and a new read through
an already-open descriptor cannot enter the driver after removal.
An open descriptor by itself therefore doesn't require a second lock
around the seq_file read.

Ordering still matters: the dentry belongs with the DMA pool device
and must be removed before tearing down the list used by the show
callback. That only covers debugfs readers, not other users of the
global kdev. I'll keep that distinction explicit in the revision.

Thanks,
Pengpeng


