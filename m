Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA55606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gN8rr1dI;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Npock1GZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6amu1oGj4ZEyd2uSTin8lR63pV6gnkFW0vpYQT7/SFU=; b=gN8rr1dI4p4/R8
	7LEw1gjUiOgd1EKeiQuRqKJjCG7DN3hM9qtI+XsHDsnVG49dWT9gwMCis1R04imltnRt/hzzyf/By
	KjiEtG4oKlr/knmvKCEh5T4LSnrD5dEQc06JVOpVphaAgD7XZN0xQpUmDfXsewDJb0QgApHRllnN1
	gi4NN91jKayjK5QAuDG4B5EkM0mCK8gQNlHizELiaRE1IWIDNygH1HBlPfXnRbaMDb0gYS8dLQ9RL
	81ngvpYSAB2IiIpXCJ+1kvU6Un+hbcMWmbX2RtCLR65mVrV9KSborCgM/SV6N02DVvkTFl8O82H9b
	rpdoq5y3s6yQ/vOjFVvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6D9-00000005f1U-0GWe;
	Mon, 30 Nov 2026 18:34:47 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69r-00000005cz1-49ba;
	Mon, 30 Nov 2026 18:31:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063482;
	bh=MbnYj4aeeFIvNDqVv4mbKwyLFdIR1NbL+uvfp352hys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Npock1GZ1SodZOB5Ys2PjTIo7UzCcWOOzsgKBe8wAmGfwEik+HInuVMdiJs3/kXWe
	 lq9ody+YA14Ov8Ut0aBxcTNrox7pqQHk2fsBlIBTxA0QBXWHl8lhrQ9gu652yAwVNr
	 qRqZGIkXXW6+ukIivkWGbLvUMHqcUyY3gbmFWMem893hoN9L5oq9hhQbsngKIEyjyo
	 iGmm3pYbum24OeZY4piGX9ANym2xtyZflDN2dVCHaT4LK3hk/kzZcGPKImQmrJoqR6
	 BpLTbes4w/4AXENzBW53bRU6JBA0i+1Y5LoYmbLkSEjKbIka6iHGM4IVYkZMHgVIRz
	 ggQGqPghqwFOA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 808CE17E0A80;
	Mon, 30 Nov 2026 19:31:20 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Valerii Bokov <vlry.bkv@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] media: rkvdec: vdpu383: configure the reference read cache
Date: Mon, 30 Nov 2026 13:29:51 -0500
Message-ID: <179606297700.348956.288451311704197508.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261030-rkvdec-vdpu383-cache-v3-1-ae188ccda977@gmail.com>
References: <20261030-rkvdec-vdpu383-cache-v3-1-ae188ccda977@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103124_188743_1810D847 
X-CRM114-Status: GOOD (  10.62  )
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


On Fri, 30 Oct 2026 10:40:43 +0100, Valerii Bokov wrote:
> The VDPU383 has a reference read cache with its own register region,
> "cache" in the device tree, which the driver does not map. Its
> configuration and read limit are therefore left at their power-on
> values, and those differ between power-ups. On RK3576 this makes H.264
> decoding of a 2688x1520 stream take either 22.5 ms or 65.4 ms per
> frame, depending on the power-up, while the values the vendor driver
> programs bring it to 3.6 ms per frame.
> 
> [...]

Applied, thanks!

[1/1] media: rkvdec: vdpu383: configure the reference read cache
      commit: 08e46c097f21ce1da0f2ac42c3ebd25379c98229

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

