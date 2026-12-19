Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23902606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 23:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ukMTucOa;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=rvKa7n5r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ovov4jcsjctdr3ubNXaulyZTkxcA2bT2tFjoRGN+DFc=; b=ukMTucOaMjDJYZ
	UU0JWJZcjBB0LLfHvSL12UfI2ZpC5Ea0WVqwMwpJpUjusnEiyP/LZVRj1zsiC0HERAF75Gau9l/Ec
	BwoxF1gE2os2C/7VE2SqfWhW1XIlfqu3OBwDOoUYoYqvHMtszGrsXOIIsGC6unUdrQ2d5+h2/0Y4O
	qrwhNskVM1GK+pi9PUba9Fay8/HzF7nSaE0Z9havDd3iffEIDB85JOOBH3sX392vyk+k3Ywc/l951
	T2U6wvh332bKN2y/E1L62CKF1nFSAFeHQloa/fO+pyNmQcqaDudgVo6fsrfrEFcJQbX6VJDEC6qYq
	E/dMO31j4aQVB4kViuWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3Yx-00000005QCk-3hlh;
	Sat, 19 Dec 2026 23:10:03 +0000
Received: from sonic-euwe1-0017.asd.mail.yahoo.com ([34.2.82.16] helo=sonic.asd.mail.yahoo.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3Yu-00000005QBc-1DPB
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 23:10:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048;
 t=1797721797; bh=Ovov4jcsjctdr3ubNXaulyZTkxcA2bT2tFjoRGN+DFc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=rvKa7n5rrItpUL/7JFs0dSHibGuDg16jilMcTlDY/f0pQcJCBbTuIK9tBKaUedPVmHd23p4XYL4
 0szh0Pv1s+4pfq0EdKambjK8+sy+N1e10XkU6tsvTwZUFqzI2/DWOjcDNZVu0ePJ+3ZLKnr3eh8pC
 INUaTYKFY++Az2gQ6SrYCVq4quQ82A9l+hp9zCMG0WEoL9RLQsb9Na0OlLF0XUcetfOSHOqYbMSa5
 tnlfkkuZZm3VK5SLndkJ8TLqDwhexJq5Kl3lCqDMjbCyUYRtXU2vo2T6X1i8k6/LEvIx9otFemVbR
 qwzqqPGIFYvwtPdJ5X0jfKSIqjzQEllEJOCg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797721797; bh=hdcwKtYYw/jDTf29Zclxn/hKVlvS8fkb2cgD33FHBsZ=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=CpSVf7Pj86I6a3us1s7OOfcGHVH
 hz0TZL4YrykUkPT2gurgRaFuSMN93rdvzxb4/KRr/wMNezNf1vekj7yI1Rcy4AmIvPig0YJCfPvKO
 voPMUGkuJI/CfXA5n0QReHv+MsmH6eK06h2MjyDdwFc6T+4sk8MAGbxNWJNmFkmgQkQPy8uMUUsZm
 ZegYsL1SUs5JA/Dq1smIQEwU7sKBkjbqxO28RZVcKREIOnZmyrp+qR+PEIpo7GxoTxjxp1+z4UWpb
 BGB9BtZhZCJWoWzBON1UE0gsslssqezUdvR3wfu1gL6V/u+9ZnL3NuJ/V1OYNNPQEXn8zsJcRCmGK
 gKWpWlg==
X-YMail-OSG: BWnSuFwVM1l2RpD4yfI_V8965__ZFH4F.Av.VsdOscobU7Y6Ms84.2_Z_Euneea
 ViQigrwCY8_4sWhKCWg6nhuOgCcIbxA3Hhs9bAYb87oijbWtfJJYbGEXwP7aKZr1uAfeS8JUyvsf
 fQY6270QnvexYqeltedXFmzOlgIv8yBfJSKSoIjwTDJtJvi4q8qvMpF6J_DYI8yz1j6UN_UO9hvf
 obekn6sEX_ONXQ9Y1CgkwArNgDmTYKxt2SlvJjuBgUfpI2yMxshpGOkGy1howSrWDbnufhbJ612U
 JlMwhLn8HkvNKK5WdG37sk4w4AZ.6aTsHP1WyGfscu..oR6VH1TBZjENbBQlYD23UNHy.jMLr1fu
 TIul5WBX8YwsHNNPVxIbFyKub_qzwGRQxCWVfciXZSa6V7W8dkWKVO6B4c9khglv46OcgUlwLWaF
 jRfnKQiGfnk7FAOjkDQaNH7tex_xOGY.TipXOJsAh4GEUfxNwCoXUWHwZ39HCNOIKGcFrfa2jMzj
 ieESNDvAoL6OBTEzafYioSkJklMhwmjZOsy3v3ZuPWa.rXX.eGnEHs.nfIX.lF18WZ5FDXcN2c24
 ijuHT2dE0jFuIhRADFkTX5ONqxfV_DWiscyx_b0Tq7dQQsCKYmFmMUfIr1.BZQm.Bno2ik2.1uS3
 7GPC5IbNprkMPXe6_MCMeGBSFtVHd3yOA5waFqfUCUDsW8xeNsIHR59TN4Qxh0wBRQftqh.1UIPh
 PDB89ORrMr1bClz5fH24qecKUOZowV5l7438nxIsXYio.tN_RBNYwmelHn3ZtuB7i2Ro2.rrtAmt
 3tkhePKrX7UE.qN85k5k8WX0HlDxIruliBBXMMfXiVqE0sNjBOoR_JJIM6Fg_y_Cg_lt_mZxmuEl
 oUZoLdV6jtX1uzZietMr0y95zLj5pFUMoyuQZ1K7zsRCfvbuAVGMy8HPdk9PwaGnSUCQzTQ845KG
 KVool1z0sb6ZCrzcalmrPgkHLc8IxoyXm_HSQBFiqEluNpPulw_OhxuSwa4bre9CXRJE_hdkFCYN
 IVT2V5muACkqU66MF7dAaqt9nq7HXk_qQ71lEB1pQq7gloWJhAgSeBlBEP_hLwtFgmzaBfG0qUEm
 NCSEOpSTwLpj07rs5SPlA6eg2oD65rIlV6j7mhcpAcNurIzvoivK87dzCRcUK3WnGdDkztEjuI_N
 8IncNrUTPRx1WIDeqhXj86H5UIo9vv4tjhK9a3rGxKJOQUiu1T0cM5a0XY5KzweohEFast9PoTGz
 XiT46OVYh_aK1NECcfrobOBn4Q10cEkbdxvRFN_vbZOVnbxu.HAtNHY4ieTdCw4Qq8ygDWOIUSIS
 tBmhv8ZBw9xnh_0VI_73FVrHsGo2wsuv38KtPiuk1CTfQ4VVFFhUo8MRov.ETMEFFaDzF3W56pOJ
 HSb8pEkMyobyvI5qjdTclj0tc3g3Ujjl6v0mPvKZTeShnrZ33UHdrQTMmBlZz7pJGcvzV03uMT9k
 63knCYnQY8NPoJ1Y8uN3.9d7F5ityNsXEddIa92W3OOCHXq2aRIFjD4T9FTlT8YHMnkeIbTtIVkZ
 L_pVjaLBGDj34FQyHTwVhW1EEuC4yTuWjFgosp6gx30eXwtMfokQdpD4VCOHivTG6HsxBKbAH83U
 9hGWXv7BKq17Ki4TTO38N31oQyjEzpC4sCu3B7EqRcoxDCO5Ke416zUiVoeumZjEuq6ADDAxcqu2
 CvKglrKkl5K69d46CxVcUK5NoAsanzC1Y3g7o2rO2WZNqz0LJf4LYL4qTslCpDXUtrezWebajkPH
 9s5XTem5cLvoxoOkXPEztxGfxG2HgjtjsyYdRSuJ3OZppFdHp8Vo8vwXBybRKtHBgWVZDaD.6kX2
 1xjAV6HZzmKV55aeBebnKBAA_3wgeSQovmoPLI1t9UBlnldOv1QACCjIxSFIzPYji5ZyHceAtN0U
 44XbZkO2Oo1eJqC9_cyF6EikyEZcwTJHyHVktcFv0NcD20TZ82Z6WyciYelfZPtr6gV_OQcpryl1
 8RknPkbsNpPKtRW8cJiUR
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: b980b002-97d5-4ac4-ab16-42cada558a10
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-105 with HTTP; Sat, 19 Dec 2026 23:09:57 +0000
Received: from dip109.lsn.ir2.yahoo.com ([87.248.99.118])
          by hello (SMTP) with SMTP ID 933fd49440e12c88c22408b76dff2636;
          Sat, 19 Dec 2026 23:09:51 +0000 (UTC)
From: Tomasz Unger <tomasz.unger@yahoo.pl>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Umang Jain <uajain@igalia.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] platform/raspberrypi: vchiq: Stop kthreads on vchiq_platform_init() failure
Date: Sun, 20 Dec 2026 00:09:48 +0100
Message-ID: <20261219230948.41655-1-tomasz.unger@yahoo.pl>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114-vchiq-probe-kthread-leak-v2-1-72735334a731@yahoo.pl>
References: <20261114-vchiq-probe-kthread-leak-v2-1-72735334a731@yahoo.pl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_151000_492865_FFD7D31C 
X-CRM114-Status: UNSURE (   5.64  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian, Stefan,

Gentle ping on this one. It fixes a use-after-free when
vchiq_platform_init() fails during probe.

v2 uses a forward declaration instead of moving the functions, as
Stefan suggested on v1. It still applies cleanly to the current
stblinux drivers/next.

Florian, could you pick it up if it looks good to you? I am happy to
send a new version if anything needs changing.

Thanks,
Tomasz

