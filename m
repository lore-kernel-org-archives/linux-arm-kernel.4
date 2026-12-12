Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACE1606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z7kEFwL1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEYMP763
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5fe4ReiXEHIgHJLu7CItCgq3ZkpFxzyagSgMdX1Q4PQ=; b=Z7kEFwL17hXM2I
	cWrODkFoRpvB33xKmUtphdu8ngI9wrHw9lD04UQSk5Eb3H8xTdV095dhL/svqe4YUqp8eKgtlituw
	2kG+xEO0xMNo2FlDxJRwLX1GZBDm3RUoiV+09zPStSkrfSDkmbWezoa0tnPcUJhLKcjcKhReOWjSM
	73cx4GHQTnNYKTEVqgWEkt4y4FLA19DKTwacgOOOPqsNE/cIQf/GLhSBpTHh2I4eawrUEIeHv0o38
	loQYJc8DAyJWRut2PIDaVp4jvzE1dWgQkKadFHHcgZXnEH9i3CWw9CHnF0LV6Tt9ThvCfKSMj82yE
	fj5BdYJHaI3CMzFlqEHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJz2-00000002oUQ-2gZG;
	Sat, 12 Dec 2026 10:05:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJyB-00000002oNY-0Zk1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:04:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6DFCA43C1B;
	Sat, 12 Dec 2026 10:04:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81DDB1F00936;
	Sat, 12 Dec 2026 10:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069886;
	bh=5fe4ReiXEHIgHJLu7CItCgq3ZkpFxzyagSgMdX1Q4PQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kEYMP763tE+k49F0K+FClTspDWHT43ZlQkZMC3NohCxVGOt+7iieatm+Kag1eiRSn
	 lquH+TzNAJDX+dm7ym27aX7JIBK0EwubMjEcJD/CCk69r3e6bJ1ZsiITO4vEVwJsh0
	 wiFN3QV1wFvZYZomYmfLmkWfCy1pdokn2U/DqKg2+8VCCa54IKmJzbfURDaeWt/I3P
	 DBWgkhl0gd8L7AQD40u16mw6tKS+D8wCE6u5XqOEx4netrvNHP3eufsMaTC+6fvDbY
	 CY92wZdldVFuJb1P6/rTpp0p0PKRoZIGQD4O+WD8hvnddKGEuCAOHkj69Ur0mvkG2P
	 sJS+cRCu7hftQ==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: fsl: qbman: Release the private memory node reference
Date: Sat, 12 Dec 2026 11:04:11 +0100
Message-ID: <179706983798.3104288.14927082219085622741.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261112023119.118215-1-zhujun2@cmss.chinamobile.com>
References: <20261112023119.118215-1-zhujun2@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=656; i=chleroy@kernel.org; h=from:subject:message-id; bh=7+Iyj+K3yeAMHskoaumj6wQh74BTeP6e2ZKL7soo7u0=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLymjYZJ3pf/OQmVX6jPrh+3dOl8/ykuGZZ/5DzUWnY lvIsh3mHaUsDGJcDLJiiizH/3PvmtH1JTV/6i59mDmsTCBDGLg4BWAica8Y/krKdS7a8kG3hG/e h6k68rNNnif6byvdFSh/dPHaG3svOsox/LM/brnbrsvkkqDUDlX3YxLPLn3cf5Nr/Zypv6TXK9d uimcEAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 12 Nov 2026 10:31:19 +0800, Zhu Jun wrote:
> qbman_init_private_mem() obtains a node reference through
> of_parse_phandle() or of_find_compatible_node(), but never releases it.
> The reference leaks on successful initialization and on errors after the
> lookup.
> 
> Use automatic cleanup to release the reference on every return path once
> the reserved memory lookup and any reg property update are complete.
> 
> [...]

Applied, thanks!

[1/1] soc: fsl: qbman: Release the private memory node reference
      commit: a8404977c6f938435e88f6d3e17a21c1b4c05413

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

