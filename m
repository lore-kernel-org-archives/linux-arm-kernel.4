Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F25606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 19:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GcawTxi9;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=MPDlQqc6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NtEjQ06h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:References:
	In-Reply-To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=; b=GcawTxi9+ZRMFb
	dSG63rZx29lhjFFU/IPNceo5HqN5wYlR3cN1FG9z8bn8/HYyKDH+u+IlnmuYSm7pOjxJpq/cMwpJ/
	Z9vy4YFpKpq2aOVCSmp/QjTVcL+i3CVymuuopH590wycYlQz746dR0NojPgly4ryq59xCHcslr79F
	yWWEK4ddNRnDTW4A1OTTy0DodC1CwcNefOlDRPpwugO/WUAaP5haGRDm++G6xSbUuTjcOzx3BmJU3
	V+gjizzQ8fr0VmmEnfo9WTwTG8czZLi5UxXO2IR3MccHYEawZXgw5NcARoHHez73oj67Wka6wkmRp
	J2Khm5BAhXEqK5jNOrZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xji1X-00000001pHj-0eqT;
	Fri, 01 Jan 2027 19:10:47 +0000
Received: from e234-60.smtp-out.ap-northeast-1.amazonses.com ([23.251.234.60])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xji1U-00000001pHD-3hgj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 19:10:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798830639;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
	b=MPDlQqc6MD0dntF5lvFAd4hxzUNniyoIbgSCBZqxTZ2FTj51b3SAI0clxI0uo8nk
	1sv1uvGvmEjl/UR/0gNTOgpoa3YFvphm4TVbvhqi8omGjdu8zmwy3W8NYwt2QNo5IAl
	kpH/nkFI90y1zd0SfY6BlyxgfdWFqKFa2V05xW/k=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798830639;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
	b=NtEjQ06hxOffJYJ1Re+kNYDNyEqN1TnzgeivODmB9nflLy9LUiYI3Qz+tRMOLkl3
	e8S8Wh7ZbdzqBcEmsRW48lPBwqfjx8bovtNI5eTtEUMRga6uNqldOHZdxyDXT0VH6h+
	Rr8B60NEwh7bzvaP5ugp+f9A0ERFzV1Im3z+Y46o=
In-Reply-To: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Chia-I Wu <olvaffe@gmail.com>
Cc: sumit.garg@oss.qualcomm.com, andersson@kernel.org, 
	konradybcio@kernel.org, abelvesa@kernel.org, 
	robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, srini@kernel.org, ekansh.gupta@oss.qualcomm.com, 
	arnd@arndb.de, gregkh@linuxfoundation.org, 
	mathieu.poirier@linaro.org, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
Message-ID: <010601a2d2a94960-0b77614e-59c6-45ce-957e-40a804347e1b-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Fri, 1 Jan 2027 19:10:39 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.01-23.251.234.60
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_111045_064022_67A8E993 
X-CRM114-Status: UNSURE (   5.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,
	USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chia-I,

I ran into a related case on a Surface Laptop 7 (Snapdragon X Plus).
I boot at EL2 with slbounce, and my local 7.4-based kernel attaches
to the DSPs started by qebspil. As in the X1 WoA overlay after
8ba94ea5c001, the ADSP remoteproc node has no iommus property.

qcom_scm_assign_mem() returned -EINVAL and the ADSP FastRPC channel
kept reopening. I counted 7,308 failures in five seconds. Removing
just the memory-region reference from the ADSP FastRPC node stopped
the loop. Both FastRPC channels bound and the built-in speakers
worked, but this leaves the static Audio PD without a heap.

With qcom,vmids present and no iommus, fastrpc_init_reserved_mem()
still takes the SCM path and never reaches the identity-domain
check in 3/5. Do you know how Linux can tell whether the ADSP can
safely access this heap after the firmware handoff?

I can test on the Surface.

Best regards,
Jizhou Tong

