Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA90606A69D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zjKnuuSC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QS8akVLD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fP7Gzafu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=; b=zjKnuuSCI0sQfBncnVvDcbLMPk
	NZVw0s7D+A/Wp89oir1dmzvZDRblEqFBWLICG8lpZznNycPIGeHXUgmIoLXEVcGBMp8rn/52e/yfI
	X6/i/KL21Hqg53L/Njok05cN/oLzwbA0uEWKl/LCzM42rOQyd4CzFwrlKjAVx8jPfIa6FqBTUT3En
	C6lDnDIea5BezDWM9gFwBESzqayqDrwb99LitiVI3pbVGNgnC6/7gFpYTALJVXF8ncQ+yeU/wL0zu
	RdYdRuG4CdNvyUCBsV0GdYN8/HBVb29KArEqNrvNzZuFDdSuj+RBvP8R0S5nq7CbiC8Gzl8OfiQaj
	WL+6Wdfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUvu-00000001zIe-28X2;
	Fri, 18 Dec 2026 10:11:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUvo-00000001zDm-1RiY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:11:22 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q81K2015411
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1N2FC6tUAREK4xYcrBwS6l
	kdeJ22Z00cuc7TThNdA9Y=; b=QS8akVLDxTsMOzP4wQlRfEasrZ6lh+hwMYQwim
	JVK1zelFf5dEshGisV+pLLE2yVneICy2JjulHJ8wLc/clHA1AfD6L7ztsxST5Xx5
	Q5CehSPzJKbdSIve7vCNc/RaW9wl/qwDOOovZx3A5b5JVIXdiLL/25cfeBhPBvUd
	T39Le1NKuDd2CloNyFQUVGTux1m16X0TojfyGOOeci0lozLNPs2lkh+05NgALCQS
	nOq9M/j57B3b7LkJVpCdtCkH01k22eriKfK879xPPIjzgnBaiUADVstiNUcuQgZm
	3npk0SF4tptyNu9LA2ceX7ARMqAEIkFa2ico/X6rexgAP+4w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab4nd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:11:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495c71055bso411412585a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588679; x=1798193479; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=;
        b=fP7GzafucvG7xPueYRhQghgN/L5m1qF4TX39pQbZYDXKsC6VYaHFeVrDbEkut1yANp
         xE9ylmufMvlLg6Txv4S1tySwK5xGf906gePJt+RknMHvv1uMLPZSXrzCZWSERSrTBFjR
         JnfGh6bPMhtXQkGwz4eaeRXTCTsswcBsZDIFw/fiab6ctUObL1rs3mKvDz4TsoDkyI3P
         tqHP56yZE6r5kGsUCASA3W8M5jV6XDe82uMYSmrX2vyKQPesxND2U3qUr/a29DpMr6/c
         9tC/KcH5F2PerqzwMTmm1FMUud01vIBgdUWld7+RLzrRQ6fXZuYeCut5PWt5ilFot6Ru
         lfcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588679; x=1798193479;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1N2FC6tUAREK4xYcrBwS6lkdeJ22Z00cuc7TThNdA9Y=;
        b=lEClx/ZSBp5W/Dezij0/ACZzaNKZEIU8kXDoZEms5vpT/IdNpBhN62MdbI9A/cysqZ
         PfnhGUJJh7teNLHSlg1aOG/o5Ea1bWwxCEQNHXerveBokYNZ1ssZn8bGCak4l798AwLF
         3FhI818PXxVg2IGUDWum85bBTnHRYfErcK06oBxL3oE/vuEWucyWmIf+04PfblTzrSa4
         ILGIh6CVF2/vxSQJJFEKZ4Vei3MKT7nQGG3uhqOxNAsxwdPI39DS2oPesiN5w2Da+WOQ
         ChEe5s2QweExk4omw5I/IY7UUlAiZn2aEi9Y+dLhO0D87KhQFSdCY7mzB8R7jNt1ebnK
         SIzQ==
X-Forwarded-Encrypted: i=1; AL+hErHQAtZlwrkzXvW1dNLx5YFfB7Uqd/E/hSLNAqq1FTD9ncKyizabu3jr/9VyeF7vE/n0/tlzM5oUyfNdAtQc/tAK@lists.infradead.org
X-Gm-Message-State: AB4q+uGx4VtDPmCHW8nAtuYbx620RGSUdARc7MQMAdi4PBIbGpqsSoWq
	kfcS90N37zyqgVguiV0u5+y6ozxmWSg4qt65+ILRgejSG3JauUPTqFCUCwWVEWmXK94RXiBgkQU
	p+VKzx4VObsCK8Q0MKVozVYvRlgs2n1k7DL8e05yukgE8bVVG5cFb+POFM6a2CjGG8PbBiB4zGX
	Yo2Q==
X-Gm-Gg: AZFdTZd6L+gOiz8nalWdb+Acr2uowcF5kWPK9DkgYyf0o6pxJAttmrVNWzJ5aGt2c2E
	aiESnjSJ9MNp0CoMz3XcFtHlKnDPGNmKkwIhmg4IMU2pj3p/dvtb8fIOt73HsJFcjRrPne6rsDU
	kdCdvC2AoQdHfDepPMXGF/AJIKhZpiTf7melEHZhAi+Uf/ZbCayAV+1npgC1VS+2hPzLYD6jLJ1
	tRBhR9K/W8YH5kDAHlJI+J8oPwZmCw3iQSJbOGiHJiS815l6g6XVZvIsqTCWKEUTBc03ZzjBUXG
	htCYu5cYEPxfENnhgw5NuywRasIKh+ZrEwWjdUKZ15DtwwoG5oyQngx/1zGBW4c49FiLKUhp023
	J7oGD9uvKeaHyXX8AHjTCs8APq/updzAfNcjQM58Q3SZbp+RbjH8BwyuOwxadT7l6omkC+2njJ6
	020pkL+Vpy+0H5WZB+LsmC4/ytewNIiWbu9pxNXzHLxTK13TkXHbquTr2HXDuLzshyfFeQtLQP1
	w==
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr922430985a.75.1797588678495;
        Fri, 18 Dec 2026 02:11:18 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr922427285a.75.1797588677979;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm13191216f8f.16.2026.12.18.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:12 +0100
Subject: [PATCH v2] gpio: shared-proxy: make the module built-in if
 building the onboard USB hub
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAL8GJWsC/5WNQQ6CMBBFr0K6dgjTohBX3sOwKLSFRu1gRwiEc
 HcrN3Dzk/cX722CbfSWxTXbRLSzZ08hgTxloht06C14k1jIQl5QIkI/egIedLQGxkjLCo+OgvM
 9TNwChZZ0NFAodcbayboqjUiuMVrnl6NzbxIPnj8U1yM74+/9tzAjICipFbqqLI1xN2LO35N+d
 vR65WlEs+/7F3aXkojhAAAA
X-Change-ID: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Chen-Yu Tsai <wenst@chromium.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>,
        Arnd Bergmann <arnd@arndb.de>, Will Deacon <will@kernel.org>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, stable@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1938;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2uZOujc2csyAfKnrAmxQNDnLMqoNaKg4SGcjRD9kuuY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQbE1dFwM1Y6+mOm8UjiFo1FUHGS+6eubBrFt
 cdK8FqUl9WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUGxAAKCRAFnS7L/zaE
 w/6oEACA8TFbEajDTZHleHffSgGVB0+pHT2F6pJQ1wELKjGbe+IVmQp29I8umNGGx6ncme3QEsz
 WB0h03ZnpiiqXUl6/RU55E7vLFRvX9Q5zJdAS97/NGhJqFqGxjoBbbzarNtzaSbvbogCovBztZG
 idVM1AARwRytu5tk5YMZCEIwpmd5WiRmB6ZG1wrNkUuWZK8se9sHNYdcjAb9LNJEdW67QEsrmgG
 ToAhM3svJ+av7WqclXLs+rTz/qRwNwiPOmPA3bglbR7Th3xYC5ZnNkELOua4tTRpZ6S+5HyeY6M
 0P19/rareUehyRap0QkqHaT2WkLKAYSc/QMQET2TlDp3YUG+d8WXpz4Q857BZjeF3d8wTp9fBCH
 9I6TPsXdkmeUKfuVQa3ejMPR4gHhUgiqXuWcK0jPM4CZ6InJJEl95cXbtGCOaCyNrgiMBNCFVth
 gMDxaehrLaGq8CA6v00NlPld3ZFYy5+1j1a7x9M3lqaJEEJj6Um+XM6YTGsmFgLjpjgNF78tZR8
 /eeROkO98DqaGyotlWLMVlYxySh/D6mzemZrNLwwDKaE7IlyGpcHvAvyr4rhPmvBtH+i67T498X
 JNS2ogqLzVdpwg2DlyxIruDc/Hjh3UvEeRM5YnqTwV7+k5vD5vSWFVY4xvI5ocImKzOwE9Gwzq6
 QmrsPqPAd2rGTMQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2506c7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8
 a=bSWYRtQkPsN6Q-GNILYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3zMgq2rMgASo
 VHxkBvITwFfiLSrP2ggNezMhhEvSC1qOm1mrlSbJtHNTcsj5iO5mxjPwu3xSqlcuKYy575Cp93N
 VZYSIk96jkrnm1+iPAvVBe7aH00k0Yg=
X-Proofpoint-GUID: FOIjwguGOiPDi-XsXPmbaVBiZO8nuVF8
X-Proofpoint-ORIG-GUID: FOIjwguGOiPDi-XsXPmbaVBiZO8nuVF8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX60tsplKCdfKn
 +1W0ecZTWbqWeAFHle568BFkaYzyRpGzugZANG8BxjLEDo2/39VL5DT125J1xhFRKNM1umeYzPd
 IGjimwQkRd5HcduUmlTSnBQEKebpmUS4zxfufKq5V8b8vwWLoELUKEvArQ4LDPBGHMI8N2xS9h3
 jgOum/OGjLoBIuPdTwAuulNbf1xokMs1IXB9jJHwgiM+cNPIhQLRhPB1IbLm/HIPJRd1Rb/l8eZ
 S6VwPokOh76uumghMarioz33XwK/8ez4/cY0a4ifZCFmB+BvNhfVQoxYmuk2/L9zQnEvkFjSEEG
 LxoJDpWQxQPSaYFDNqVZITpRMyxpGN1aRdAYgpLQ5IlEbpTpCMQqH9QiKmeZHabMfCQaQb7p7kZ
 oS7QbCacKz8FYUU/zo1w++OJJ+i4Gza1LguY7+TcKH3fQNFzQAfHaVbdreJtQkYHyiI7vJ8NaGJ
 7fRfbT9sewnDq9qEUug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021120_556363_D38C2916 
X-CRM114-Status: GOOD (  16.04  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the onboard hub platform device driver needs to request a shared GPIO
manaded by gpio-shared-proxy as its reset pin and the shared-proxy
driver is a loadable module, the hub driver will enter an endless
deferred probe loop.

Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Cc: stable@vger.kernel.org
Fixes: e992d54c6f97 ("gpio: shared-proxy: implement the shared GPIO proxy driver")
Suggested-by: Arnd Bergmann <arnd@arndb.de>
Reported-by: Chen-Yu Tsai <wenst@chromium.org>
Closes: https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com/
Tested-by: Chen-Yu Tsai <wenst@chromium.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
FWIW this could work as the alternative to reverting "arm64: enable
HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
sailed...
---
Changes in v2:
- Don't leave 'm' as a valid option if USB_ONBOARD_HUB is built-in
- Link to v1: https://patch.msgid.link/20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com
---
 drivers/gpio/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 221f48e6c27681e7c750fd8dd60f0b72240feac1..2c046e873e6e51d63a948e5f202459cd50e4ab3f 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -2223,7 +2223,8 @@ config GPIO_SIM
 	  driver.
 
 config GPIO_SHARED_PROXY
-	tristate "Proxy driver for non-exclusive GPIOs"
+	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV
+	default y if USB_ONBOARD_DEV=y
 	default m
 	depends on GPIO_SHARED || COMPILE_TEST
 	select AUXILIARY_BUS

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


