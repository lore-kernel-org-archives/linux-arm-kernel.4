Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7BC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YZzPtIiD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHotqles
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TabfWEwbUh1DuGZUtNHgRFqVS43AjDuftbxJWB8Vk2U=; b=YZzPtIiDIqtX7i
	tUTiXfvgQzmebSVj7PKCdrLzpMhLubFQUoHDwH4FcdE7Off2AB3liNnsilKhNdG8P+7oE/yhmbUpE
	a7oTdTgqJPzOxd14w7EHJ93aSxT8ArzPrFktvZ7PjLMNVXCpm32eeSR3DmTwu/6jkAkks0K6K53Bt
	PahgZY6nqAFEgG/g7+49s+6qO7Ai/cnCveA4+qhX3abQBNf163/KiN7sMBvxIKcz32yrdN5R+GkiD
	NFBLipFSWRV6i39N+DmrU00L7/ggTz1XzH24PjXX76rfOFS4pycKBp9AIu5q2nJv0d7iue4vroxlr
	ma2F13i/nNjaiIsKdwxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq1c-00000005gJH-3uYo;
	Sun, 13 Dec 2026 20:18:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0R-00000005eYV-2SDj
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02BFC612E6;
	Sun, 13 Dec 2026 20:17:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C4251F0156A;
	Sun, 13 Dec 2026 20:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193034;
	bh=TabfWEwbUh1DuGZUtNHgRFqVS43AjDuftbxJWB8Vk2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gHotqlesoeABpWZFcI4UrdT1NYVa0h1O1QSJcn3GjSrqX5Xa045zHUhJbVbqdJ8O7
	 6xTpkXi7DkukeFQjs1nq509H4xbQ2PsUH5Hlsrp1dqRCX45IO54xYQjp+g6stwSwLX
	 lgGEe3QCDQLuTXV2zu35NgdOzDDL7xlfp8CcFhp7DxcP76sINj6pjvkVvO8EfhGcJZ
	 gGR55vX7toOyKJY6Z2stL7rp61uthTsu1nNoEglWBr/kUiFjUr8NBLa+qAxXzamn1F
	 1Q0LILvT/nhVuwXx6SGkZQMz+ED3ctWynaoWEgsZpbWRzxKm/dxOwhmTsYEuqlMgPo
	 uEnl4pbo/qjOw==
From: Will Deacon <will@kernel.org>
To: Frank.li@nxp.com,
	mark.rutland@arm.com,
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH v2] perf: imx9_perf: correct event IDs for counters 9 and 10
Date: Sun, 13 Dec 2026 20:15:53 +0000
Message-ID: <179717514201.1239793.13277101280933010077.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
References: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 18:13:09 +0800, Xu Yang wrote:
> The event IDs of several events for counters 9 and 10 were derived from
> an earlier RM revision that contained incorrect values.
> 
> Update the driver to use the corrected event IDs from the latest i.MX93
> and i.MX95 RM Rev 7.0.
> 
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: imx9_perf: correct event IDs for counters 9 and 10
      https://git.kernel.org/arm64/c/e8914949c062

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

