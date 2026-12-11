Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C147606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zsNHzyo4;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=fp4xTEfg;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=IijorSFt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:To:From:Reply-To:
	Cc:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rh8riGTq16fZXxYWPfw+z79rvD+8lBZPGwLbwAYzGkM=; b=zsNHzyo4ABylOqyn6wv8YyrNJM
	AXtyDoRHz32/3vBHDcBcg5Mgg+sO8hrfct1CJY9vNAjPYSF+6Scl+vhEGSTGlBYJFFdLaS3GsSh+E
	qerJMzXfZTvuCnv/7FBFZitnxZZ/XRRxD+WVjTNniMg1zwuNc0LU81QZytdj0rYhixkn4X12oNReg
	5YIlXACNUAHuLPN1ItX2Pucnt9JCfCR7NGCggXI0AshKcJar9czStXL05/0WygcnYY6Uhp6M0ZmW2
	4fbqTCdczcwgYXi4ql59RN3AXfqHPEfIAF5GaplSgr2XeWdQZCmlqLKGt/246oMJAtc+yF8dZfJaf
	e0Sf3AXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzD-00000000aPs-0lQS;
	Fri, 11 Dec 2026 11:40:27 +0000
Received: from c177-14.smtp-out.ap-northeast-2.amazonses.com ([76.223.177.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzA-00000000aNm-37VV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:40:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796989220;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=rh8riGTq16fZXxYWPfw+z79rvD+8lBZPGwLbwAYzGkM=;
	b=fp4xTEfgoL6rxP6sjRQcYqYK0yEDmV+OXX0rFl4OOL73ynft62dacna6k0YhzukP
	4mzUrq00m7Zry7W8SZrg2ahUa/rsbP1uaama32HJvvtIAeU2nTXs7WhiXhjgX+Mv25n
	O7MxGm4jkte8drOrCNOVHh5M3Ycbx1ThBx426zYfKsVcszxqTuFUhdFkC5+dmQEF9PD
	Y0YOZU3bcQi0H2+FdxsRL2cRjXwCj4bkCg8Xnmj78I5SBmy7HLARhxEQgcEkeD94jIH
	FZyX5sO/QJm3i4zunz3XJz/F6PPQK/o3eNiP082wFG5dlMlO71WlCqF3AUNsZhDouE2
	B/VNnDiwPg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796989220;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=rh8riGTq16fZXxYWPfw+z79rvD+8lBZPGwLbwAYzGkM=;
	b=IijorSFtgeedTmCYVgRiCJGnkCd0cHy2B5WImGWzh/OxQzU1lIjBVPG1ULoOLDmg
	pnJ4Nr1TDoyAe065Wch7olsqi/kL7GGzpqe9cvTWqvciT/WUX3zyoGtrMo3KzaoBuJG
	WJIApsP01ZGhGe1gVPU2l6WXe3qNMvxlrql/WJBo=
From: Accounts Team <accounts@chinamailserve.com>
To: linux-arm-kernel@lists.infradead.org
Subject: =?UTF-8?Q?Your_AWS_account_is_pending_suspension=E2=80=8C=E2=80=8C?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010c01a264e7776a-2ce41578-2d98-4df5-9d34-ca3f96d5510d-000000@ap-northeast-2.amazonses.com>
Date: Fri, 11 Dec 2026 11:40:20 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.11-76.223.177.14
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034024_936673_76020B70 
X-CRM114-Status: UNSURE (   3.16  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE,
	URIBL_ABUSE_SURBL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Our records show an outstanding balance on your AWS account. If the balance=
 remains unpaid, the account will be placed under suspension on 17 December=
 2026 and all running services will stop.

To avoid interruption, sign in to your AWS console and settle the outstandi=
ng amount.

Kind regards,
Accounts Team

https://us-east-2-billing-notice-5f7d.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8B=E2=80=8D

