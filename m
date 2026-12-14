Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907CB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tav/1Ler;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=bKy3WwT4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qbPgX4DbMeHb7Ol1LR9v+4FJ0Bu7YEOFLFD7dDizh9Y=; b=Tav/1Lert0xpZd
	KlqBkih/1oGnb1Z5j6maAeDeBDzNxMVg99JbFyMI5ABBSW89kyySl7t8wFUAGil2mUvmEehVqUoT/
	5UIMKAOun+6QSAi23AvseLbQmyW0CNmiBFPPCpjRqMTlnbtCfzr/Aic8pd8MT/f6iZmFAX/zFqI08
	dJEvjT6VpNO4g92Sh/qk/xFBL3dm4rgk3YIVmNYaxBpkk/r1B9shqqhT+PhrN2x01D3JD5wgCzaLx
	zsQ3hHMaas4FIDk3XWgxZ4CKkfuLto+djzHcOAzfK3A+CLUFJtVuOciPQRQ6Nac9p6RbKV/aZvdka
	zjc1C7X/FlxTgo+8Ct4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwAN-0000000647u-2C4h;
	Mon, 14 Dec 2026 02:51:55 +0000
Received: from sonic316-12.consmr.mail.bf2.yahoo.com ([74.6.130.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwAL-0000000647H-0nnB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:51:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797216710; bh=qbPgX4DbMeHb7Ol1LR9v+4FJ0Bu7YEOFLFD7dDizh9Y=;
 h=Subject:From:To:Cc:Date:In-Reply-To:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=bKy3WwT4T5zN7e3lQFnLGN6+VdrdCgCuN+fRcBkhKYZ7DLbDoMY9XJN+kXjry1eLxkNxSzzY41K
 Qo9l5xvSnuiHSM5MQDZNWqSXlgALUXWV5Cvg2otIzYoRnqCjDWh5xt0Kx6GCAju2yBt/jJJnczYxK
 Z+TPrv8TwdcGZInD7hdMj6tRhI/1ciraJ+ACQAWOqvvkHcA3Hf6JEQt2G4NDz+SgxssLOWNTT5vcs
 bTsFPwwklmvcR7X9NP7vqKUY79zWTSWFxmwEQId3/ocjszJXGpyag5HjHEA6xN5iO2ptod1ESMQFN
 mL/+me5tiL2V2Cyd4po46o9/5p++bFrZ5p/A==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797216710; bh=gfxNC9zlzM5HRLWyxTEL7k8d6x4RMqcAcyw9+sP0T+2=;
 h=X-Sonic-MF:Subject:From:To:Date:From:Subject; b=ky6RcF4A/GtoJqExdKKL/5Bc38K
 5eO4hg2dSr25Z279fEe3TLBujyDLWxK+rRYcN27JQJC0R+wciDyrlL3J1IMHuca11D+hPptt1jHyT
 gIKwyK5/YlnRDCujG4XBxyFs7t/Ymy+szcB+qVa+NcSA/IKZqgbIckir+c/6agSV3cAyn8oorrl3m
 ZECvBOzdDjB33M2u0GgeGETWn+I5tuVHi46o6IJUWhNDrPfds00rLJI1XmYD0m2suXDGU3U+ZY2h9
 uvWy5pvLWo38exJWta6tukFyC86zX3ZBwmVhDG/MWiC1AKBSy8eEY+HvQ8S7EV1iFjFqHLlCRqIkF
 3wNbPvg==
X-YMail-OSG: 2my6e2IVM1ktP2QJsqoIWTHYION9zZvvQLXjmR1f17gql8690zz51gsPULFXIZj
 9s6QdzrH85c.Py1CpstyYV.gW8szBrrGCns2Kkqg7PONN593NGog2gpAqodbhQvpXkJId77J7Hbr
 4kYVhqVJkdfwSdUBaThXJlZJLWWYlglyStxyTmczpxfN0UVtKcSpat3TA5mNNQwjr87JFU_cuMXk
 xDm3Fvfq0gQ20eI7UXx6KspH213EXjinkuX2UOs3bVaP515YvWAVbhntgtAAVGi4hj7WzGwz7npW
 Vkz6AoP9xmBPZ._nmwZBNqHzSxJJsVF6a4yiNKb1qeh4k33azpWA43Ma2bmIOGgiCSB2twe2CRz7
 onZnBisZxnN6S4Pr8pfQq.elCOGG1sHA8uFdms1cdmyyGKzNClKzPsTfGYfxWaY7Red0WAYvIfld
 T.GPjVVpTLaUrvohOQfTGJNCkMfiH7pMrny9tsKtQ3O7YOgSNGpA8xwO_bF4Xtn0BJFtYfK7B9iu
 mOj.l9nfPnnaAgMC8IEX_N48HGE3dCpjsLhnLfYMDhwkw4Xd7J3T_EyVbCVsM7eX_uNm1dgeOht.
 b4kgeyJj98rTywVpGdvvtdAkzY5Ck86PBqm7PKpCikqzZQ9_wbpqDWJReyGS3H0SLvxvLdkSVIKg
 bEBTnOQgT1_F8X_kYC7jO9zdmf1cUdbyWLNQobTAJ7mrShZJ3rIl87FhuUcStDEz6jibmVwEr1CM
 p4vqwT.3DI2lx3i3gofQrC5XNHSJmldXUz0k9tyKGX7oOnd_JkRUaQYnXb.YrxU5gDHg_H6VGKo5
 K13PXlmjCAumRLR5rYK0OdgYyXq77IUeaw.8ahYpWMVnObPOkBCcwsQiFD3OCysWFwjTNeeIJs9H
 e6L2WqtZygMzmoAPUsUBYWV4msA3nm54XL.VoCj68.OdYOYlYOfaFIQnQl8Wc2XBPNAhmT18QSPp
 bEhfhTKTAES4K1QNFusAb00607s4amHbxo.HC7P95AGGR.TuU858TxSojvAvelsOOVna2OX6rwkw
 hhVt7HhVhktXlx4MMnRYYrY_uZBDmDm2EOu6bP7DWgVyV9oBb.JKuX.q0Coptt73.CsapYHrRgw1
 K4IpRzSHZnpFVeayNjYHTt9yrWv0ItKSZdKF3d_OJbaBAqawr3uHN_QrE7Czfqdnvb9agT_hNfxF
 F1jGg2B8g5dTxRlmMl1t.JOZlGYUaMRVnzNO42UdIVKB.FR9HS8F7qBrQrjvzpBaRGZeE88JWt8n
 QobTEEKPI9Bipcuj09ZsPIfwcU.sZtEzdIvay7UCjkt39IEEmr3T7pPeyvqIeHwFD09t87rPf5Vj
 sKpcfQs6tMCUt4g1hEQ0oKygnD1UKnhz0qDOaghUq9Pw8fq2VkmsaWhTu0WH0zs2UcBzqdN0fE9w
 7ukIwDra_XJt7Qc9rB73CuLnPMjvzzlAyxP4Hld_um8GTG3hcV9xPahpEJb_HIjiCs_p8tVDr3w0
 b9i2pDcsxlM6XAyChAyd8M2CVVfHHp_UwOfkomYxQih2vet0y_cHN6d07cWrn6Swnw.scVUszmXE
 FSGwdcfpYdDqptj_sWvPcNmR7XxCihL0oDHJPZE2KlDqSbYxjrB1dscED9TIh1Flvteihopxy9nP
 H6zjFjxKnO4PAfq.Tbg3JNYWvGGE6qZheMZ983dIi2O4hMogubrdeoDKSjP7hbkvCW528hXQmJt0
 4EZCnVrW2mv598OZD6HLuq_6XkncX6kySZ7YWtrpJb.CP_CIKghZiuQYo77.078L60b46_3xiMKH
 g4ncm9wgDU6tMUBOT.FIbzbq3BriahLiDiPNx_UzmY20Xx7Iu0PuIxlE_rPc7ddqtTXiLH.P_Enz
 KLGcubc0hU7yfXoen9MRc0mVhUJaRzWEJxrQBgYfXyJSpP5kHbfwDhBlRbvij5bs_mIKluHO6IYW
 oE45C15OczQusd0DWwVvSnTQAJMNQJpJk5RKYDQD2eNeJ3H2LmIGuJnmYcKjuOLyyYpi6875TwqM
 0_HnF18eTddmOqEW2mBOhb0_coNLyihrEYRpjytpEi9ogvMi4itBK2iAVIZGnrPWBSZDuUkxObq0
 VoLOEKGfYBRUy14yld24MGzXpNjsfAU6L4QO8CJ1kwYuMgKHX6lt.YA7b7WbjlaiHdbaFuUE034V
 JqJLEkA6nWA3QnOwHXvjT1VhvUFBw6xJJDjx.ZrEhPB78ClKFiei0EPcl9wqtuCJdM4nrLCkJl8M
 abIKJSLXwH7IBkq.JO3n0nOx21wW.6StOI05lH1yd_GpZ
X-Sonic-MF: <sallysocial-int@yahoo.com>
X-Sonic-ID: 51e25906-8061-4496-946c-07c84162e6ae
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.bf2.yahoo.com with HTTP; Mon, 14 Dec 2026 02:51:50 +0000
Received: by hermes--production-bf1-8768df57c-7twgm (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ccfe7b8257e41d8e967b6bed5e0202ac;
          Mon, 14 Dec 2026 02:51:48 +0000 (UTC)
Message-ID: <70b488749d319d52a6c7d32bb8179503918189d9.camel@yahoo.com>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
From: Sally Haj <sallysocial-int@yahoo.com>
To: sebastian.reichel@collabora.com
Cc: andi.shyti@kernel.org, heiko@sntech.de, jensenhuang@friendlyarm.com, 
	kernel@collabora.com, linux-arm-kernel@lists.infradead.org, 
	linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	stable@vger.kernel.org, wsa@kernel.org
Date: Sun, 13 Dec 2026 21:51:47 -0500
In-Reply-To: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <70b488749d319d52a6c7d32bb8179503918189d9.camel.ref@yahoo.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_185153_291541_6731C0A1 
X-CRM114-Status: UNSURE (   2.20  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

I tested this patch on Linux 7.3.6 on a Pine64 Pinebook Pro (RK3399 +
RK808) alongside Heiko's rk8xx poweroff priority patch
(SYS_OFF_PRIO_FIRMWARE + 2), using Debian's kernel config (without
CONFIG_LOCKDEP / CONFIG_DEBUG_ATOMIC_SLEEP). System power-off completes
cleanly and silently with no regressions.

Tested-by: Sally Haj <sallysocial-int@yahoo.com>

