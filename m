Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125DE606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 04:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CNlBi5Gn;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=mC6ceaP1;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=rBpKksxJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cEIoOD5MQLdt+lh4RYjTz3ps68hanZXFkWvZCnavDiY=; b=CNlBi5Gn6AwBXS
	QHkhAF+4qNoEEppX7SI59uzTM4bL/byBSaonZWpW6OUaux2qaD9eeqRCES9ZxATZY4OyyB2T66UHT
	qUPgCHZeszwt3hR3JgrqLLGdSRuUGee67KE2nlyTWuH1kS0UbYHxL29HoVOciCCISL0/Sln+F0ZmB
	4iIq9L+VET5YkDXoJIK+karxZuFpaQ6pquMRTurgyDTBl0BhPio//+K9z4dEM7yItKq3YIumW4R3C
	NlD/sidHXn/yC74Dt297XUkZya3Zd53fm+0CzFb7mpYqb4kpgDWQcXvepoTibf8tz5Dcm9Ogi4SgE
	czwcC24YYLeVkpFBte6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUYu-00000000smp-4Bla;
	Fri, 01 Jan 2027 04:48:21 +0000
Received: from a27-34.smtp-out.us-west-2.amazonses.com ([54.240.27.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUYr-00000000smK-2a0F;
	Fri, 01 Jan 2027 04:48:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798778895;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x+8OmYa3nrKyMKnEHkbuhfs7c83a4C5W3XOja189vnM=;
	b=mC6ceaP1T3S3FO+N8Y/NHrRFTgzqtwA6NjBLVGe1wk71j6O5A4lURa7nNgGr8Zvc
	mBwkcJ5hZYMOCixfza9kBBtH8AG8pHbm89U0xXzfcJnxfrjNESz1zB3AkYvoO3SGshe
	bEuEhAZpjDmzXiKjoul9nox1UNzWAgZGUAC8BNXI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798778895;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=x+8OmYa3nrKyMKnEHkbuhfs7c83a4C5W3XOja189vnM=;
	b=rBpKksxJlCuQU1XUCZAh8kK/Aghd72rn0d0X77jT84dBnzfn+k4DfAyt3fbC8ggP
	RP85V2uDXS2snVDHs+GrGd/x1ZMBq/gO0nVgtjB7kiomAUsKMlqnEKoW84zKvoAv/Gn
	ZvDui768uuEHHHsvGfS1taYRWM+oOV6zPiCu55bg=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Lewis Lakerink <lewis@retsim.com>, 
	Tiffany Lin <tiffany.lin@mediatek.com>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
	Yunfei Dong <yunfei.dong@mediatek.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Ricardo Ribalda <ribalda@chromium.org>, Kees Cook <kees@kernel.org>, 
	Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Fei Shao <fshao@chromium.org>, Haoxiang Li <haoxiang_li2024@163.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, 
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>, 
	Tomasz Figa <tfiga@chromium.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, 
	Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
	Qianfeng Rong <rongqianfeng@vivo.com>, 
	Irui Wang <irui.wang@mediatek.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	Fan Wu <fanwu01@zju.edu.cn>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH v11 02/14] media: mediatek: vcodec: add driver to support vcp
Date: Fri, 1 Jan 2027 04:48:15 +0000
Message-ID: <010101a2cf93bccb-62873422-b9de-4fa3-bff7-42dbf75fe44c-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20261219093423.2468448-3-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com> <20261219093423.2468448-3-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.34
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_204817_719457_8BB1EF9D 
X-CRM114-Status: GOOD (  17.87  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 17:34:11 +0800, Kyrie Wu wrote:
> +wait_ack:
> +	/* wait for VCP's ACK */
> +	ret = wait_event_interruptible_timeout(*msg_wq, *msg_signaled,
> +					       msecs_to_jiffies(IPI_TIMEOUT_MS));
> +	if (!ret) {
> +		vcp->ipi_id_ack[id] = VCODEC_IPI_MSG_STATUS_FAIL;
> +		dev_err(&fw->pdev->dev, "wait ipi ack timeout! %d %d\n", ret, vcp->ipi_id_ack[id]);
> +	} else if (ret == -ERESTARTSYS) {
> +		if (retry_cnt++ < 5)
> +			goto wait_ack;

Hi Kyrie,

Sashiko reported a problem with this wait on v11, and I can confirm that
it happens on real hardware:

https://lore.kernel.org/all/sashiko-outbox-279296@kernel.org/

If the calling process has a signal pending,
wait_event_interruptible_timeout() returns -ERESTARTSYS immediately. The
signal stays pending, so every retry fails the same way and the driver
gives up without waiting for the ack.

I ran into this by killing ffmpeg while it was encoding. The deinit
message is sent from the dying process, so the instance gets freed while
the VCP can still reply. That happened on 18 out of 18 kills with
SIGKILL, and the late ack after the last one caused an oops in
vpu_enc_ipi_handler() as the next encode was starting.

Could you change the ack wait back to wait_event_timeout()? That's what
v1 to v5 used. I think it was changed in v6 because Sashiko commented on
v5 that the checks for negative return values were dead code, but those
checks can just be dropped instead.

I made that change locally and kept the 100 ms timeout. I also made the
IPI handlers ignore acks for instances that are gone. With both, I
killed ffmpeg 20 times while encoding and 20 times while decoding, with
no lost acks, timeouts or crashes. I didn't try killing a decode without
the wait change, so I've only seen this with the encoder, but decoding
uses the same function.

All of this was on a Lenovo Chromebook Plus 14 (MT8196) running v7.4
with the cabochon/linux rauru-7.3 patches and some local ones. They
include v10 of this series and Irui Wang's v8 encoder series. I haven't
run v11, but this part is the same there.

An ack that arrives after the timeout could still hit a freed instance,
so the handlers need a fix as well. Your "harden stateless decoder
handling" series already has one for the decoder, and Juntao Hu has
posted checks for the encoder and decoder handlers:

https://lore.kernel.org/linux-media/20261209192802.65789-1-hujt25@mail2.sysu.edu.cn/

Thanks,
Lewis

