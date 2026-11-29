Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB7F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yHD82dOb;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=wdbNgkbu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0xdCC6ko0JgaPNwY+anM2tha/Zi+heGCqn23eR8lM3w=; b=yHD82dObrB1eeH
	OInH8r0DD5XkgQVCE53BJEBTLM0MM4WOtRC4ujlgRzIGB8pIM9r4nIwNQihGfVR9J6KJH8f0EX7NM
	ZzAxxsk4dkrNQNgu3lNk9kesRXTGyLi0/h92c9wg9NtUhMo2I7i52PT9siPvdOxB2onbg+iIJ/3Tq
	2Cutps4K8yoI4fyMkyqmtmT9wd0mpQLLEKk4s3T7a8IMoi6ssAb36atOqCHWH97mqW1/Uj31OvKuG
	lAt4vwSKJ3yWaRVHh0WfPivKdJAXrIwOxf4HETGNYXCDCLio7XjMpwKw1NulDOFkrXNW9qZpCmh36
	JCAhQXLdVZcQzM09DOUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXc8n-00000001pT6-1pyS;
	Sun, 29 Nov 2026 10:28:17 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXc8l-00000001pSC-1bfr;
	Sun, 29 Nov 2026 10:28:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795948089; bh=0xdCC6ko0JgaPNwY+anM2tha/Zi+heGCqn23eR8lM3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wdbNgkbu+ATeI0uOKNkhQyuYvteCqavc3W5l12Ka6MSQyMYDgvlCnTOR0DY+0MK5p
	 wHimZ+3xsddJ4KHJXWaMJgGKDrBqGt8TQgjeS91WVoayL1tHM7SX5/BZjEAFejrhGu
	 2ks+Ly/hAsCCgGbmtnj5xxitfEzJakwCreDNasxY=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 70412497; Sun, 29 Nov 2026 18:28:04 +0800
X-QQ-mid: xmsmtpt1795948084tlpqr2u87
Message-ID: <tencent_3933771EDDEC0A2D216B7836B4991698D307@qq.com>
X-QQ-XMAILINFO: M0vdiI0AC4YkgsXF6Ec7CauworIuHjVwjoIq7ngzvJWPl/X2aRJs6e7q8DcNkM
	 E5V+QZn+cnSgpS9LUzbNmSmAYewvtRxBfwJn3TYT9qoKUWVYhhN64yWt8a904YeM+RWbPbhwNTv8
	 HycT76+ylPM3IFrz0yrvQhxBFgKVP2u4NuJAW4nhzOeer40n5nP14m0LVdGNvtHXoAnVddb93vh+
	 QGSs3u/9jOiT2bpE1cFGwMuIoZR+PwaSkHi/GO7mhpb8nJHSx/wI7lbZ7WvPc+ia6L94Eibg0eYX
	 EZyMTISt7lzN4FbiFdWTIJaPqlZGZBQIJhgt8evbXgDrOgpgw7w7mmL63Z9OJ8+rIvtvZHCr1pfa
	 IGdrdMyg8igkWVXuFCC21WL1Ns0moWsiwyY4pjhzAU9dEBHC+j2hqszCQccG291wGN+Nc0UtjTkO
	 YRBHYkzKH0KOjvgmd9bZISP91SynMv4LDuzIZPfE7R1CO1GsJdaYCmoOP9YyEeMEPihoejZOTUBz
	 5NyZMfcX85srOzD/r/P5r1py6pOMzLveleZk6PpMOGYNw14+9OOv0TqghY0+xuB2nFPM5D/HFS6m
	 s/fvQe9A4cSeQv13ZtL3OcJkQ8s9cYBj/kOJWF2gjXQM2H0smasHfP/u/mkYYUdqINIkNaBuzCH6
	 6ed2KmrjFCNNGw9SIjZ8Y+X3FdJjVEGPGQPo65q94EPHi3eNHRK3pEX/id+/pfk6tfVQ1JZ2TXdN
	 4u0XXr6bysQkTr5Ye4JBN3VmMM4sbogaVU2Ag5xee6Is2N+BWk18KTOJ61H+rl2cX/YMvSMXL72b
	 TD+VZOfpUR/jX82WCZD4f8PnUtvuyoVIYPLE+Q+0/w4J0LCwf+VQUgM/ByAmCNDq0HkGiyXIhjcZ
	 JRx5kTITJCDd6IJO37XRO19s+4Ti1MwxXe75Jxh6xrKYt9zen5hJ25Sl+AjOknNPTOawgKr+jQo+
	 hfYrofqLRPKaoloygunuLnpCY8H42jfD5YRo2s/mFhY/vCsbraMunF34e/QiAuzXFscxMrbLf8R+
	 hprVHiDN4eEfLxUakuiXfM0d376BM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Thomas Huth <thuth@redhat.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Pingfan Liu <piliu@redhat.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Anton Blanchard <anton@samba.org>,
	Russell King <linux@armlinux.org.uk>,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] kexec: use phys_addr_t in generic crash_free_reserved_phys_range()
Date: Sun, 29 Nov 2026 18:28:04 +0800
X-OQ-MSGID: <20261129102804.1007-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <awv3eVjAiS-5bdk2@kernel.org>
References: <awv3eVjAiS-5bdk2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_022815_768113_D829224E 
X-CRM114-Status: UNSURE (   8.38  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On Sun, Nov 29, 2026 at 11:59:21AM +0200, Mike Rapoport wrote:
> Which helper that would be?

An architecture-specific crash_free_reserved_phys_range(). arm64,
powerpc and s390 define their own; all other architectures, including
32-bit ARM, use the generic one in <linux/kexec.h>. I'll spell that out.

> How is x86_64 related?

It isn't, really. I only used it as a control run where unsigned long
is 64 bits wide and nothing gets truncated. I'll drop that sentence.

Thanks for the review, v2 with the updated changelog follows.

Jingyi


