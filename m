Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B84606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BS/tCGVp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K01LKlS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tGdQmM7x3vVzLE1O9Nl5/iExfzE8fVM5D8EHlzrsNyA=; b=BS/tCGVpNQSaBN
	o9LMi9hbzV5xyNi1rd4JCShNFOEh1YjJtY8/c8bYHlYCJgK0OpZQ5JRb7C63ghaOmNFMgbXRMjqSH
	Xh/jtwzxc0PoP4vWZrLigYImFWQ8SQgL0mwhbAD8MZzbtNsyUJbOsrOX38k5ACTCKFdpNbOH8w5hM
	pXIuDb2uMfl0j9cwho4l+R7cSLQVjILNfyIKesQG7yHUd8ca/8Nj5+xZxKSELgbz/RmNb3iy+kd3Q
	4AWE4T98epE9frv6Xwi/bWR2aC/ASF1GTJWUkqtCcO0bs99UxHWl2qObobttXTtvWVNf89Cmdr0H/
	D+H6Xpbo6RkZwcmb/EiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZl0S-000000028uK-3T4e;
	Sat, 05 Dec 2026 08:20:32 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZl0O-000000028u0-1hUC
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:20:31 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1a3c08d6928so2582802c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458827; x=1797063627; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGdQmM7x3vVzLE1O9Nl5/iExfzE8fVM5D8EHlzrsNyA=;
        b=0K01LKlSiyO8Gj/twVe+DHVvuzyfkUiEKC0sVOW6nvkjhq8lP0ItPQTvq3me5JiGkL
         sEB5+TLZNJLNzkg1ciej2f0D4ROQNdEj17Os4DHFpg3+tJWhHQWyiy9nxo53mcohH/tt
         TSXtzIWRkRF7VeNkgUzHaLUeN8CHxWNNWR9SjBBGw3MY1HOY98YVs3dfpOGWEDCu8HLc
         zu6TSLWWmwi83fZJZHZKvk9IuqpE/ITWEA43lLmx+qQhBWu/T/N3nm23Gm15eJvZE9ZQ
         hFUOg/oXq3hnMIyur9WYpxC2am3Bq9h7FS0+AmKocj4hNVmhphQexSWc5iF+SDWCrvjo
         5ELg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458827; x=1797063627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGdQmM7x3vVzLE1O9Nl5/iExfzE8fVM5D8EHlzrsNyA=;
        b=kaHBGAiZ1n4CZ6U1E8ajAXXi42tEISyr+UTWxFUfUsk/h4uKc90w07XU5q7J33UnWX
         o2BlMLzyb7VhB7JlbvCd+efgtg1kxrahrL1XsmfXXrJ19puCpOjFSduzv5ZY38da6uRl
         WAosFevyNQp0GL+Xkjc5UeFCawDlTwcwQAoXcXH5U1VDxhsee+Gvzi43sNScWHlVzu45
         vqmJzA0kZhktamSXViT6iv0AZA5X3OzysPSP5m8JJNzpk5GFZIqyB85E+zNJL1nWky5p
         SzqJkpTKnxjfdjEePLqvdrilMQ31gAKCu1X3oDa7oRTUaeKUu1jM+CN1T09wypPhJZSG
         B3VQ==
X-Forwarded-Encrypted: i=1; AL+hErGdF+HV3++gFYpVYbwIVVzkXpuCR2z1G5e7ueb0tMgfgZh4i2v9jTPu+TQmTGWUVML4xqUn2o+L328pYaXEgVhf@lists.infradead.org
X-Gm-Message-State: APuU4Z9m0ncT6ILOjayYJQnJBB1HxeFsMckUJhY6p6Uqd43/L0a1o4SA
	p9s2v2PhsLFv3083kpGg8gXzYVdiERXgraPoDfFFrr+wV0mYogsNVy0v
X-Gm-Gg: AZFdTZdhkhnOusMfCeUHVBZmVigTx4/UJUF3dRk7PNyw+bJyyBbt+KW8CY6slA8pVN1
	jAtbFAgpMFjdQrjPhKO9DFlZiGQCV2NM+nAE4Di9nEERwRMZYMHx2dJVLcccX1Xaorrd/B6pHlY
	iloHB42o91j9LO/mno17tSB4mZBuKerW0vb7T9y2lMLL6io+N0h2D8+g2a6OFmEoAmMsHn82lQ3
	Qa20Jkn0WL2vd7Ct5A49BUDe8hb/K99vmjPHaDxkvIWDek/14fGwb05lcQzdXX+rDLaIbZ2q84f
	WDHraSnQ8j+d81SxR09obDvDXITxkJskiEMiPR1HfmdkFHvXtx/tTUy4eHozg8B+NZARio3xmsm
	8TShks2pGO/SYw4/rr1HXZAMFhbNbCFUQ8rEn6K+NmbjLFSxI8+k/n7alzdmoj0af5j6p5NR5ds
	Ly+9zxsNGXRDgngiqUZPImWDIQssngsq9z0/wOiurxCw9OHVscIKvJe8jVgmtTXmX2F4PPNTNor
	BwHCjQCXgogQrSZXpKky3/DSTMt+vgvY4nCF/gg/gJLvZX4MSR6iba635tbgPPTNrT07cAbqk5L
	sLx0aQLFTC183GD8qv1Dvftd6l2kamwq2n+tc1iG8MDLH1Rvf8GmqUzfm1QQk39hV0lPcTNp1dB
	B6pyRFoNJQ1TzIQ==
X-Received: by 2002:a05:701a:844e:20b0:149:1b5b:1f25 with SMTP id a92af1059eb24-1b5d711253amr4624858c88.15.1796458827053;
        Sat, 05 Dec 2026 00:20:27 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm17560789eec.19.2026.12.05.00.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:26 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Russell King <linux@armlinux.org.uk>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/9] scsi: arm: Fix eh_abort race against the interrupt handler
Date: Sat,  5 Dec 2026 00:20:23 -0800
Message-Id: <20261205082023.2596563-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251150@kernel.org>
References: <20261205063229.2518424-1-praneethb2002@gmail.com> <20261205063229.2518424-6-praneethb2002@gmail.com> <sashiko-outbox-251150@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_002029_891086_06C2F9D3 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 06:50:47 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should the Fixes tag reference 8fa728a26886 ("[SCSI] allow sleeping in
> ->eh_abort_handler()") instead of 1da177e4c3f4 ("Linux-2.6.12-rc2")?

Yes. Before that commit the midlayer called eh_abort_handler with
host_lock held and irqs off. v2 uses that Fixes tag.

> [Severity: Low]
> Could this comment name info->host_lock explicitly?

Yes. v2 names info->host_lock in the comment and the changelog. It also
says that fas216_eh_device_reset() and fas216_eh_bus_reset() take that
lock, and that fas216_intr() itself takes none, while some of its callees
take it around fas216_kick().

> [Severity: Medium]
> Does spin_lock_irqsave(&info->host_lock, flags) still race with
> fas216_intr() under CONFIG_PREEMPT_RT?

It does. On PREEMPT_RT the lock leaves interrupts on, and the handler
runs in a thread. The device and bus reset handlers have the same limit
today. Closing it needs the interrupt path to take info->host_lock, and
its callees already take it around fas216_kick(), so that is a larger
rework. These are single processor RiscPC boards, so I kept v2 to the
non-RT case and said so below the --- of the patch.

