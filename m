Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A50606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sQyn7/X1;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZY67atgd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6Pc2dWECgFNEXcOT+84LabR4fHyv1zBy76lB5u0ewLA=; b=sQyn7/X1gRMzl0
	9DTafGihm+Vyteo2QafFHKWA1czSCH2FK5rrPLnQnBFO00DfPJwcYos8Hlk7EPZLSHEP+Bps+iUOJ
	WZOULXh1AlSvkK0tcWITgQt1c44kPFMHSQ4Fspbpb0wIQjDz+2Zdi9+QnHcD9NZO5N0vMLmkZREYt
	DA/T5aHu+4J+Y10vWSqwEjbefIioYL/fpAdfCg6X/XTbTozfDtaD3KMgPJpkgrOishz+HfpulSclK
	jDuVoW9WJKMVQIdaBKCtV2LQIceTbu+czjV5t+j6SGIVYXnnY0O7Ex7D4Dvp3sLh6pztV1XKcL09j
	D8/DFcZ2m4pPOzwLAQLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6A8-00000005d6u-3QSp;
	Mon, 30 Nov 2026 18:31:40 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69B-00000005cQ1-0aY8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:30:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063438;
	bh=rUlmZyjLKAHL8Zm3JbcuuCEdbqPI6ciO5/nYcObKEn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZY67atgdflu15v3PWTufGLVYFVUDrUCo86pFOSHViVajIJ9WzA3/yjP/fawn8fczB
	 88HmXQrrV0AkZ61j37FTiFTE0xsdktSaDvMUg4MkODBjtCqqesJUIMpPFNwdxB1y59
	 HU4hHQYMZx6AhJLNtLOTtUi1xkOL/FcGrmPno1PkLD30d3wvZtS9jAQYVCEMGsIaMP
	 trdbOILyNakeR1NO92W7OyIwD+C/wI+wWstniPwJUbNP8mXMx2WuDVxo+FC2afkkiC
	 T7wF7N5mvod7EBdfPKCQMgLmybJ6zzn4Huc029hj6M/Q4EeVUU0E3Yayee7LKc4u9o
	 AZ//qxQwlEUUw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E894017E09D8;
	Mon, 30 Nov 2026 19:30:35 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: mripard@kernel.org,
	paulk@sys-base.io,
	mchehab@kernel.org,
	Caio Vinicius Ferreira <contatocaio.ferreira7@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	gregkh@linuxfoundation.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: cedrus: fix typo in comment
Date: Mon, 30 Nov 2026 13:29:32 -0500
Message-ID: <179606297695.348956.2056656718467032384.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261007140056.7447-1-contatocaio.ferreira7@gmail.com>
References: <20261007140056.7447-1-contatocaio.ferreira7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103041_656379_E12B8D62 
X-CRM114-Status: UNSURE (   7.23  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 07 Oct 2026 11:00:56 -0300, Caio Vinicius Ferreira wrote:
> Fix a spelling mistake in a comment: Neightbor -> Neighbor.
> 
> 

Applied, thanks!

[1/1] media: cedrus: fix typo in comment
      commit: 82299b4d48a365fabfa9deedb8a9e85427a24d3f

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

