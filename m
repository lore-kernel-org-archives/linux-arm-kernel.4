Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAAB60A2623
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 02:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ApORYwZD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miOn4vY9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2o3e4X8wK6eDwF0QNVax34RrXhSDQ5cwNj45a90SYY0=; b=ApORYwZD/p8+wG
	DaVA1U9yTUNx3RtRt95d+tUW/7pam8hr1kPWM8OxhXCc55wtaxkjI2nlxmO+h1SmK8Lxek7ZN81fB
	BDyNwx6Rm9xZYwtRp0nVqZFeLjlJh+NKyrTjBlMeoI0CKCFQnbsDV+cYQfQei9xMvHR8plw9+ETH7
	54pe2iLvCQMoCHhV1HoeVqTq/EfEl/v15YXYuOstCop1IznvHTGSD39J+zLEpz9zRpL3ZBf77Uvhr
	5a1pYZIuc7qCw/+XGu7RmKJ+69HQt4YtHJLcU4nBTu4dB0WHsiAnKS+sc8nVs6DiirpJt2ZCE7ouK
	p4Qx9keK0RIgAY8o1/mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0v0-00000001UmI-3WJD;
	Mon, 28 Dec 2026 02:57:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0uz-00000001UmC-2Ioa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 02:57:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EBB6E410F7;
	Mon, 28 Dec 2026 02:57:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AC791F000DD;
	Mon, 28 Dec 2026 02:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426620;
	bh=2o3e4X8wK6eDwF0QNVax34RrXhSDQ5cwNj45a90SYY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=miOn4vY9PBn1knhBkIKTQ9XIlneOpJqtb8YKPQxhtri2O9Oxn0ySJ9VKVMKfzR/gn
	 ZmOyzOuycYlvxPDhunynO5pvI8q+rviYpYU4Qq2DunDuveFqAY4wtxwVOEpjJgLgJS
	 1K+pvz+nVC33xkSGK/rKWwiysOBYNIH+WSb7kES4gWCaTpjPqjCBuJNZBaHynPxAa7
	 bQdcPb4/5yhy4oeDZ1WDAoFcaHN131UvyOwIeI7p+T3RBcwcbZDJX26fRsqH3B0Z7U
	 bhAf71jdn9JRH/QZkJMQfgLk0BtL8WN5bp6smJhW3BNbOhDJVgth/VrfCb28JGB2wn
	 HGtkij5PXV5uw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Pedro Sousa <pedrom.sousa@synopsys.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Ajay Neeli <ajay.neeli@amd.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Minda Chen <minda.chen@starfivetech.com>,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] scsi: ufs: Constify struct ufs_hba_variant_ops
Date: Sun, 27 Dec 2026 21:56:37 -0500
Message-ID: <179788642748.1776527.2871103635344619056.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
References: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 16:55:55 +0100, Christophe JAILLET wrote:

> 'struct ufs_hba_variant_ops' is not modified in these drivers.
> 
> Constifying these structures moves some data to a read-only section, so
> increases overall security, especially when the structure holds some
> function pointers.
> 
> On a x86_64, with allmodconfig, as an example:
> Before:
> ======
>    text	   data	    bss	    dec	    hex	filename
>   19751	   6896	      0	  26647	   6817	drivers/ufs/host/ufshcd-pci.o
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: ufs: Constify struct ufs_hba_variant_ops
      https://git.kernel.org/mkp/scsi/c/814e5a8192fa

-- 
Martin K. Petersen

