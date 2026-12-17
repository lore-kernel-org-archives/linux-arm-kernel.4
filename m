Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78557606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=afBPh79n;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OZXgz4r3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MpnUb+eL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=; b=afBPh79nPdox9Il1poWyo+8rW8
	JYbsZpKolTIHaidaolfRlglZb/QiygVx2X3vAB+7X/KZThni+HUaYeopwSNqYSW5oqySx0gtefov9
	0y7BaIRrXSbRhPyaJVG78+JOybLayByGxWSln9MXgcciQpdNlmRnRT7Pkz+k4uxdvnI/GFEbjUAVw
	0p9AKRO3Ldgc9YuaBFKNd03N8wyYV7aQber7DrQy9oKmeDb/zITCMvPJRvM5dEkbVCIXasc8qKvsg
	WJSMrlbE3TlOswoOYD8W0Lbd1rJEPL0AyYtc7aOGeLlV9PkZMLIfafKwR0nxtG37DssAYp/3gnkLG
	hBL/T3hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAMf-0000000Ggsa-0McJ;
	Thu, 17 Dec 2026 12:13:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAMc-0000000GgsE-0D1c
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:13:39 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVlA2376034
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:13:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpf
	Viy5wxvQ=; b=OZXgz4r3GbzJHl+Gk9DMbAX+Rqr3P4zgkgJyn6SWnPOKLpegSOO
	Bov1adnmf2P6UPvXcEYLw3zN8a4QQDofOC++wD4jom6lwcsq6QWCaYLVDVKHHP9o
	CDFWi01kEfitYV+HT1cPKaVTMtvT2jJBAMIuLveQwsrDgteLxf2tNEwrO713KKel
	NjxA9H9KE8NLnd1XHT67m4IGlfWH3YNvI6nE6Cb65S1WGUT3tVf++eV2Pk0WjfiG
	oBW0rCC+T02YrX7Dvx+cQlwibdQ5uln1MrlhMv/QfDAYGjpEeRmdPPMzFqTBRh6N
	bQE9yH7T/B6cBwq76irBj4f0gv+T2peBZew==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjhmn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:13:37 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dd762487so7051976d6.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797509616; x=1798114416; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=;
        b=MpnUb+eLPDM0yEb51u2XocOXdKeRY5JTIMbbyWR5+Qxfe3YM2L+gA9AiDNVC/IlrC7
         9lH8zqlPuLD8Zo/SC1KRFDBY/43wuMQwmwQ6lV5fV/zEwVFwvfyQJM0Hhcq8bnPkIUEr
         kSnWeyiplz84fEt+1b7ITKed/ZxRBkEzVIt8eQWW4uJShklH2+25l3JrKwpyFVxumgxd
         nUtcx6U/PAJkC60U5HRDYpmblMZptQMqQUeV6g5RqR6T9gH/gKq7FQVLFn6JNsDQwdJv
         NgS3+ZDXXDSFcONBsXhtCzNmZxomKJu/p+E0si0XskGrVLeK+HfjngWeiq0109wrBZto
         AVgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509616; x=1798114416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=;
        b=IxGLG2UCrm/U3exC0FwGGi96449PgKKZZNEK9PLzChMYYhdrlL+E+KGE9QBawGnb9t
         mEl/7kQsKn54S9q9djTnHXfTDVxYIC4JDxc42MsbBdkGYuiRucVlb97jxTai9XC5BBoy
         tcUkhgvQSpYCCR+7Bg7GYHPtSf8jyyAPmj4Hw4P0yDKhkjY8qWeoZI7fNhKqMulA7+Hg
         bB8HB2Gf2c4PxT/E9AWzOSuwD6Yu1dBvD5JEa33DwxFQAhbADqbz7NmM/pvwBq5B0OjC
         caP78LGwk0Clm3osO3jU9fiysXAL27RY8/N6LU2ZVKnP94w6n8Vq1sRWsrf1G6uZCasL
         Vg8g==
X-Forwarded-Encrypted: i=1; AL+hErF5rqiHvaHMcsGbTxTTS9Rgwv37efKzuioeRBqiK2/pUz1PTutijGEO8CDhgyEnr051OKd5jeiuaW64Ca318RB+@lists.infradead.org
X-Gm-Message-State: AB4q+uEVCB7GoduOdMQbVapenC368bvAc4m5hKVYe+2CEtDoVVHBfeHu
	zJwDA8ZmMuzA886+klYeuD/toYR5AtHMS6Wfot7UnG/xDiKp0ZlrTNsKsDw+NDXS5+99+C3fSW1
	dvtMfJAmFty2tG9ax8N3FD5C8f2fy1DX4c4h5vMrilo5hTGapIOF7oq8M4kzkDy4ACEi8DL+7S2
	GpoQ==
X-Gm-Gg: AZFdTZe/D3qzBL2VvtmnjFr4xw4t/EDYvnMHfv0OCoSswqXfaGflPwD9MrOOx9NcUrh
	4ODMnHMk3xNALQoCZK4z/5WOyk7ZA0X+y50SlhBQJi+MyxwiPN3/C+azGTi/sOIIIi6RnSACSn+
	6PeLNHS5rgiMERZfyvuz6GiS5+5movNEtMvga72SDmXibxmV2O1d/Z2SbReQFiHRrtzfqvwkvzo
	erue3IkmEAWCoCuTioMWcy7EMxFhDG4jaNJaFeptOfw2j+Qv0yDIrGbj3YWXhO6EyXVoMFZv55N
	v6VjgkHERynm5TZZ7rl5pYoArZs9wmtv2cdXBkI+KNEbmkGh15sH06HFSNNrSAmQGseVyLmasBH
	l/ZWyLpCO35XkDAjhS0/w8Mn5gpfTMSQeUT51Nzk9vKpNBd9UCB9fYzmKEMmlKEBKyf9iC3erJb
	eFhOHr/wUuPGmn+7EQTFv9tTCjVL4s86JJgn2zO6Fcfw==
X-Received: by 2002:a05:620a:a18d:20b0:93e:c12c:f147 with SMTP id af79cd13be357-94f13b33d92mr174698185a.81.1797509616454;
        Thu, 17 Dec 2026 04:13:36 -0800 (PST)
X-Received: by 2002:a05:620a:a18d:20b0:93e:c12c:f147 with SMTP id af79cd13be357-94f13b33d92mr174695785a.81.1797509616012;
        Thu, 17 Dec 2026 04:13:36 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cade60sm168270266b.8.2026.12.17.04.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:13:34 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Linus <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] pmdomain fixes for v7.4-rc8
Date: Thu, 17 Dec 2026 13:13:33 +0100
Message-ID: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0OCBTYWx0ZWRfXwlTPRjpFxE+M
 QPPIoBUKb74rqRUYzr1f5Hu/j6voiZB+IRlE9NL4vsp5g1us+O/lBFPltynu8If1YfRSbIZR1c2
 7kQHK+3rQv9rDbwa0w1S4FcmV2lLakE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0OCBTYWx0ZWRfX5JJxaaZk4XdN
 iHkO6mQdDyfh6S88Jz4jOdC+uxSeufV32sRdHgCwk5t8QltMxkrPQmC137150748qK5UCqnFWR4
 o2TT7NFt7ZR0A18raNV+at/4I/lmjPtba1IHJ45sU50MfpmJoDl6ki+rTo+h54dNbGUSwwWRo4+
 2ld2+Cgx8MWu+/McSxiy9+kpwhvXkb4Weq5dHGdWdpKoPi2Eze+FAfQYx416dIDRpyIklAXCPpp
 oYRpKGwvuWKcZfU7rLlrtLSgph3xZWtH7RmwCLd+fN3Ufk8llpfRyJXO/a5E4pAwrOvf7+rizub
 L01R3ZestlBMvIBjTvnbWJzJw1Sd4zc7fJWe52tW/hl//HKhm+3DP7X4CN/Y91hQdI5uns5h+uP
 kEoYk3+Ipa5vLQRfmvDMJuabXXUyjOeWM5Tx4dJvnCkpGtHXCAM0H22Zn1ZetOohMMx9zMwq7bv
 tFhcGceH8+DmNrY9nUQ==
X-Proofpoint-ORIG-GUID: yaDZIr1Eh9MSfbVn3ZyKnTHvJEx1BwE1
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23d1f1 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=CaKr5iV-ihaJG3ZqxI8A:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: yaDZIr1Eh9MSfbVn3ZyKnTHvJEx1BwE1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170048
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_041338_117023_01CBED9E 
X-CRM114-Status: GOOD (  11.20  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Here's a pull-request with a couple of pmdomain fixes intended for v7.4-rc8.
Details about the highlights are as usual found in the signed tag.

Please pull this in!

Kind regards
Ulf Hansson


The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc7

for you to fetch changes up to b04f713a9e00297db9f43b9714a3e5f9789d0033:

  pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors (2026-12-14 12:00:21 +0100)

----------------------------------------------------------------
pmdomain providers:
 - Various fixes for provider drivers to error paths and to ->remove()
 - imx: Fix suspend/resume order for iMX8MP
 - sunxi: Prevent NULL pointer dereference for pck600

----------------------------------------------------------------
Alastair D'Silva (1):
      pmdomain: sunxi: pck600: Initialize pd->pck in probe

Arun Iyengar (1):
      pmdomain: rockchip: remove subdomain links before the domains on error

Jiawen Liu (2):
      pmdomain: imx: gpc: Abort power-on on reset clock failure
      pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors

Tian Xuechen (6):
      pmdomain: starfive: Fix potential stale domains on probe failure
      pmdomain: actions: Fix potential stale domains on probe failure
      pmdomain: samsung: Fix potential stale domain on probe failure
      pmdomain: sunxi: Unregister D1 PPU domains on driver removal
      pmdomain: arm: Unregister SCPI domains on removal
      pmdomain: ti: Unregister TI SCI power domains on removal

Vitor Soares (1):
      pmdomain: imx8mp-blk-ctrl: fix suspend/resume order

 drivers/pmdomain/actions/owl-sps.c           | 14 ++++++++--
 drivers/pmdomain/arm/scpi_pm_domain.c        | 41 ++++++++++++++++++++++------
 drivers/pmdomain/imx/gpc.c                   | 28 +++++++++++++++----
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c       | 29 ++++++++++++++++++--
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c |  5 +++-
 drivers/pmdomain/rockchip/pm-domains.c       | 33 ++++++++++++++++++++++
 drivers/pmdomain/samsung/exynos-pm-domains.c | 17 ++++++++++--
 drivers/pmdomain/starfive/jh71xx-pmu.c       | 13 +++++++--
 drivers/pmdomain/sunxi/sun20i-ppu.c          | 20 ++++++++++++--
 drivers/pmdomain/sunxi/sun55i-pck600.c       |  1 +
 drivers/pmdomain/ti/ti_sci_pm_domains.c      | 22 +++++++++++++--
 11 files changed, 194 insertions(+), 29 deletions(-)

