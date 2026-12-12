Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B817F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UU8ZL+cH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDNkMZUX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CJpJQp8A1MlH4sRTr6dXgm2wxHeelRd6gHK0sslPVio=; b=UU8ZL+cHLWkjKs
	iF59NtBHRRRzoZ5xgb7VX+099Cze4O6f9RguTVZMeoGDj43K7+ept1Zn6lqQWBkBLlvIrcHRAIJd6
	Q57ehkc822vRNssFYbOkw+ta4QoTxjxMCkNmJNp08xEBlVXUMMgRaX6KwYvAv1ky6M5fDHKrDLlyY
	OWWnKWpzQ1BKm68SD/vm6cAtUmoihhIsFEqvHB0Opk5wOyFvJ5oPB/HRiQj6nWceW0R8GbQaQSEs6
	2ushfexPFhkQIl78FhcaK8TvqpLyCmWC5guF7kdNiqTENFVEc7AwxTgYhgAfwwgSVXpLXav+BrcTe
	3NjdJNTx+B7knN3UuaPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJy1-00000002oM5-1MBk;
	Sat, 12 Dec 2026 10:04:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJxz-00000002oLw-2lXR
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:04:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5080618FC;
	Sat, 12 Dec 2026 10:04:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9391F01565;
	Sat, 12 Dec 2026 10:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069874;
	bh=CJpJQp8A1MlH4sRTr6dXgm2wxHeelRd6gHK0sslPVio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EDNkMZUXOI73sitNZX6Qj4dtB1X1i9VwSCgvO9PjLRzaxk9PU0dob+PnbE+PRUuki
	 oQ40t1AK3hwXAdc+kogTqC87zAYe3vIbmoJu4WzuHJkyMC7zJWpTbICpqJ0aga+Qgu
	 Gxr7ivZ8PvA7su48NbeFs/el0Bw5fRZAOht0veLQnuyE1W9JR69OQ8yn8EPnsBaI78
	 xhgw6V2rbHQaQH4jHGcfGfgjzG2gyfFTPZCHtz38Um51fLiWy/nO3wlM3agWtndEL+
	 jDhnpfXOIYTPW3L4s3wCVUR9dbqRjICixVZGQKK5Xec0xaw6simkoWB+R4lySToQBW
	 /os9ledBtBVZg==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: richard.genoud@bootlin.com,
	claudiu.manoil@nxp.com,
	oss@buserror.net,
	roy.pledge@nxp.com,
	Haoxiang Li <haoxiang_li2024@163.com>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] soc: fsl: qbman: Free the FQ table when workqueue allocation fails
Date: Sat, 12 Dec 2026 11:04:07 +0100
Message-ID: <179706983800.3104288.13652892806533395244.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202034811.3988411-1-haoxiang_li2024@163.com>
References: <20261202034811.3988411-1-haoxiang_li2024@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=542; i=chleroy@kernel.org; h=from:subject:message-id; bh=AwymRU1BNG5t17xq9PekXYVWNcBnwD9zHZ6ReD3dEnM=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyij48K4XUGVfpPp7mU3U1vTvLjeWrmtJCN5mZuf8J HN3btzWjlIWBjEuBlkxRZbj/7l3zej6kpo/dZc+zBxWJpAhDFycAjAR1/cM/0xnzd2979438+Ym ldeHzDqUm19eml4czf/cpLR45gN3ZR5GhgOsNyv+2M1g1FjN4pk5V2td0qPHbp8r+uZUh0VN2/n 7LCMA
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


On Wed, 02 Dec 2026 11:48:11 +0800, Haoxiang Li wrote:
> fsl_qman_probe() allocates the FQ table. If workqueue allocation
> fails, the probe returns without freeing the table, resulting in
> a memory leak.
> 
> Introduce qman_free_fq_table() and call it on the workqueue
> allocation failure path.
> 
> [...]

Applied, thanks!

[1/1] soc: fsl: qbman: Free the FQ table when workqueue allocation fails
      commit: d6f886605b8fb9621fb246cb41fbd619dc34e0ed

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

