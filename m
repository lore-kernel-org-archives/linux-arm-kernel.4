Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CF8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 18:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lE6uxi11;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LnzZGJjT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=; b=lE6uxi11yI622W/SB/UoQuIIE3
	iVA9QrHnxImzfkpjArUNyfD/4+pPNE1C4lXQ/EjCOsbFd9J88Z1hWO4Sh6UGKmgcxAqU15nUeMFNQ
	j8faI1X1/ZmGEX4zLhYp2anr3+VtBfl3CP0GoBREGzatO8an7HQ5EijpGEoleJkHGShjAgFNSHaLX
	ayaRiuv9MW+FGkRm8+sg1U0vVQRpUyJbeSDHVavXI+AcAAAgJ5XTg8NFJ4QFcrXlLFidIZ3L8R8wq
	fGL9Mzo+UQ63ycRCTvmmfntI0NGXhn+ywNCOCTxJYgSc9cOIclOfaJipEmdkE8BcRlhr1IPikUm4O
	VCGVb3Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgL-00000003NhM-0xWe;
	Fri, 18 Dec 2026 18:27:53 +0000
Received: from mail-pj1-x1047.google.com ([2607:f8b0:4864:20::1047])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecgH-00000003NgC-3iE6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 18:27:51 +0000
Received: by mail-pj1-x1047.google.com with SMTP id 98e67ed59e1d1-3b574438300so2891567a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618468; x=1798223268; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=;
        b=LnzZGJjTff5VrdaQh09IPK9KpSv4PIDgAzdi93W0bhdtyS5Oq+oPHLrmawcyfGUJ3e
         56ED3fzZlSSQ/ujVz8niwklbevecmCNi1kdssPcm91AyjzXYIjQxgdIOzMN0PfjufWPa
         w1L4svE46oYMg2pU50HFw/4pKLxTVNL8QpJoj1hnvUQiE7c9SXhZ/g7iwlWpxIwOeo/X
         245jJHUE8FpOD6xrxYZxA8QFf6EJ8bmbaV560h0BVK9IuxzopY7Sjc7tU+VYzwbiqDmH
         rshM5tcC51JvVtEdjIblYnfOekn2zaapURksZvwzFNfhvl25Ss7tA/AIX2iOHMDTd/GB
         Pouw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618468; x=1798223268;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=;
        b=HxPGhKMHKFugmuXMBZZbPUKPg2g8z1/qDZ8pLfLukRsIccjCiTCi5E/2uVjdQEFJvZ
         s34p8scit74Dt7IfhZWKve8z4z+N8NqM5Af8vbOxpEt/UehliJ6jlAsZ2wx2ZIwECZds
         /QmPIl+e044P5xdSWx7o/1qGbIrdNV7pRboq/FpnFumlXBChNEw3z8LY+gzn/dzeYjFi
         HkCO7mTbAGB/dHZ4bT42Zzr0l0BI8t+mCBi7lgvMYlvGCQQkNKOHxvsQxrdv2UyUCXnP
         wUfAwyW0j7P3O8i8y88AZ5sGWnxcJnj1fHnJqp6YVuyrhWJTvN85xV4Qo1fObsKamJDk
         JhPQ==
X-Forwarded-Encrypted: i=1; AL+hErEhsWW61/41Zn2E2Pb2AKayCFupvTlD5FnwIhMUn37eb22Tmc0pvqV07o35gibYkj4B4YOWQ5WS6ZiCx9x5sYmi@lists.infradead.org
X-Gm-Message-State: AB4q+uG4Voql7DPTvANzg2K+59wIGBW0NEcxFP8NakSbM2q7H5He7b/G
	uWGBHyfmsKdZSGuyLd/Ptpj/XrsF3p+pejBN0WGPlDV+32TtiuLH6hZ+ZXY0qHtjVhSHPqUAmMz
	QiiWwDhZF033CwY1YzGWd4Wj4k08CK4KeXw==
X-Received: from pjgw19.prod.google.com ([2002:a17:90a:4613:b0:3b5:ce85:7e6c])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr2839831a91.16.1797618467917;
 Fri, 18 Dec 2026 10:27:47 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:47 +0000
In-Reply-To: <20261218145747.13760-1-s921975628@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218145747.13760-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182747.2253251-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
From: Priyank Rathod <rathodpriyank@google.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, linux-omap@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_102749_929902_4E5D04CE 
X-CRM114-Status: UNSURE (   4.97  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Yiwei,

FYI, this looks like it's already covered by Hans Zhang's patch[1], which
also switches pm_runtime_get_sync() over to pm_runtime_resume_and_get().

[1] https://patch.msgid.link/20261210101806.1932694-1-18255117159@163.com

Thanks,
Priyank

