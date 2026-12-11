Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BDC606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZTIhIS12;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMmCNuDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VwFC9D2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=; b=ZTIhIS12vs1waEoLRP+HTrU15M
	EyBRuqNjYW64TksJzF4bN5oUqEjbL+AChfNLfJiJf/d8VuySWBGUPUE0ZT7cxGW/NXc7/g90NUxFX
	/L0vCQkhtG3yrDZKEwh0y7olYi4oqmRMO2zOG5hzOt6uoeMY9hr5K/e9IGmz76wUa7ycYWK90Dbzb
	q/jNFPLkLoDzO6waxFNRSEPTCzzsUacfpWDxLUnZLGunSQpH+Tp5cMPltsRDg9RcHUW8wvn+U4eVY
	6Ie/hy16qgtO36xqfz/xNzJttkfEee35nlKYTU4aaYygwn6BSAOBjxUVlzI2CyxQyWOy+tEwQieG8
	/qr1y+2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0V1-00000000miZ-0PZ6;
	Fri, 11 Dec 2026 13:17:23 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Uy-00000000mi9-0Leb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:17:22 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8poxX904612
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=k5DYAN3t293ngJWbt1IpXS
	du1YQ/3FCaWMVTscDCzLY=; b=CMmCNuDub9AqSomW4i5EduXCSG7EUij9ETkr8I
	uMrINtT9KMiIno7o4mdciacYpRDIRgYyYKVhGFwslK+WbnKu5ZGGbxctmAoJuX5D
	XWkDZRCbjAbNoujKSP7rd0+kQodatE5/KPnm0R6RmwXJLhOCFjUcrqny+RKpB8c/
	ZKCW5T4M724p+XBhFdu3M1hJr0/5BUJS6jNKHPs6m1YRw0swL+D2brxrYkdm7O7u
	n1wZaY7gqH4OOSuSAy8JOhbg/7v3ON04H8fVRV+OGrWHlRhj2AN3/zTIq7V52mLA
	X/4coM1NwKv84MwFippQPxFA9N1weAw2a+z9S4LCHCIVRW+Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpah77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:17:18 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99081ea787eso709772241.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995038; x=1797599838; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=;
        b=VwFC9D2EyJFmdORcO+wihlc2n7V1cPX14UTiPfUEOHdfQDFxfEnquYs19QWYOkQqUY
         gG2x28H2yZaHb19ZjrpafPZkpKI7Pm4YOko0B7WWQ6KCFlIutxiWmvvELAXbOcizFXvC
         gTvTlZ8deZUEdqLD5n2KRCQ3aWig3V9SDiP2vR/iBLg+TDsQQjDtLRuyigd7pNBr9IUv
         Jz4uQQrWX+NQ5UsCOEPYR3X1Ucz1O8rfNI6WqKs57GOsT1Qc1Cot9UYO4V/YnvSr4d5J
         46DNe5ltIgahzm0sjsJYAUB5efT5WhvZDyLWUo+QJ/CDEVRGu5vApTpGhJX50ITlWzrL
         Nsvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995038; x=1797599838;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=;
        b=q8IufraqRAQY3y09ZhlDmCeFOmiPGsxR+D2bXQLoOJvEEN3SSNvvZR5oo8gT3F4KMk
         INDpaoPQGqKXQY1TEfLlFr66OCDl9NdjGFVhwXJZuSZlLTYDRHolpCzeShdpWFO6RImR
         D6bbESJUoc0fkr/jJSxGP9qNb0wnzRXlfLUt8WzhPBxg/UXtYPauxppgG20tdNiQLtDB
         eBxSNGVzkr4YTqFbzvnzmYofiC8rCATjKAZIK0bM7LuIGXR8Lwcqc9PoJbKqRIVWaugk
         ENt+CykcTZ+XNPDxnqIYIv3yj2HWDR5SC6qoIVLuCAhdpBBq1NJHVqdBv+qqZtgQ6dQd
         5xmQ==
X-Forwarded-Encrypted: i=1; AL+hErEUx7ydsy1Os5oEeKx86ePxVdLr7JCAy8BTKEx5EAY9I5BQjSHr5hizTR3UoU8Z1OIS/pG333OVqdaHYGnUDxac@lists.infradead.org
X-Gm-Message-State: AB4q+uHOZSVitdlaDvK3cXBBQFz+vgwFsZr7oL0+d9FRqyBxRb/yQ74W
	ddIx9lgvrrmw++aQbYyhZLvIfjYQK6OvN6Maw2TvOD8O+HWZbZrPH3HGStEbZRIRKlFQGHjl2Hi
	7pR7jjit/N8ZlIpNi4qYowahQ19w14Iv5He6/2DrzW+iF8k5NAgCgY4Bcm7oo+eik4ohguw7eif
	Y9+Q==
X-Gm-Gg: AZFdTZfrn0O/3FE2zoQNdwO2lbpKWEynxfeiS/AjlaAtMFWwFn1vQ/MGR/PA1+wwipD
	lYu7HTHbsk+UHFnAm2VkMknCLuMB/xYAh4W4o4q6pvlj9q0zoazkJz+IhZbq+UcpMri+6taRo4r
	dszdzZtJI4NB9Ju3KJUgnz2U4+oi3B9MqD24D6uXIRcyC1rCK4gQvzAf3Waz6kgTBu2tt2o0rmD
	vw/BOSwWCUFbeBbHXg0+AbPeNJZDvAuKO0ho4MU/hLrm3aJJ0E9MqfWAw+J57pM8VuPyibobRmr
	PsF6mAMmVE9ZNwTZ0hMXb2qweXP5MggHXPtXb5f+9OXCjPFcDUDJ9IH4DbW4lNed+wvbFOot3ai
	cfUkkrBMUzQmEBArxM1n+bbIYhKvtBpuwF1iWR3viiiFDcfVd0qLxze2xaEd2wqRD/jIvUFzYaA
	uPo13E+buHnQYZ
X-Received: by 2002:a05:6102:6a85:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db731c229amr2135197137.16.1796995038016;
        Fri, 11 Dec 2026 05:17:18 -0800 (PST)
X-Received: by 2002:a05:6102:6a85:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db731c229amr2135163137.16.1796995037546;
        Fri, 11 Dec 2026 05:17:17 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm524992e87.13.2026.12.11.05.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:17:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:17:13 +0100
Subject: [PATCH] gpio: shared-proxy: make the module built-in if building
 the onboard USB hub
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANj3G2sC/x3NwQqDMAyA4VeRnBew1W2yVxk7VJvWMGhKwoZDf
 HfLjt/l/3cwUiaDR7eD0peNpTS4SwfLGkom5NgMvvc3553DXFnQ1qAUsapsP3wvUhJn/NiMUmY
 JGrEfhqubkp/uY4TWqkqJt//n+TqOE3lrTx53AAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1578;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=3nxlWCxLooUTmKwl27xsDnzatdOztsWrhQNrjKbT/fU=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG/fbfh3OZoSMHIK2XP2XxWgg5MqanN53Vk66T
 wZIWdDGNL+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxv32wAKCRAFnS7L/zaE
 wzhcD/0ZfQeIwj9rle1adqI6T/+lUc0gn/aZPMNsa7y9+h/cNDrEveDVBQSxMoDhi8o1e7EcTvC
 pOq3OmVwJTMVyBH3wJikq7H3JYEYxGpOxg71yjeypybf2C4B2pGM+phuuu5PUjujzJb4J4JgBLg
 LpMm/MQ/Swk/Zmbz1RXcmYf9+LABADglS8NHXc7nz4I1+WSCz1DQdGgu0R3u8fPa6W3SP2ma3fB
 npA6KOHXynpXWDPMgFZEkEkMgtChj9A5kPL1qG6Y6QCL658VRVPw/RiLirAZkGjzCGZB1ZrsjVF
 iLUQ9sHbjXOYd2zjN2x0rlEjBlhCKvKmjvE4fmqpNUHLIOsuW8nC6hEKAQSD7GWfaQXyYNG6V57
 MzR2VDo2YqsQFXJK+I//RXbUYR0D7y+TRJp8DgJUpaFsmNaVhFULDWMH29veveiGXzOFxHFbAAt
 ozs/6VsczdDi03r8xSV+yHeFuT4pUePk61jH9uItdtdAoni6QuozStCdfgpuhB//c+pOETPo9Pj
 tqn1rtUd9a1RTygZOUFs3BS3fq2S4+ehjSPfiG0o+cvkg5PNNEju/ITtdqYkNFZYY+Z0EoIedha
 iqf0rFT+UtodrSWey2zomglv8ldeGMOdo94srQYjbH2l8j8AavCU4GvuHjB8dgEikBUPJ4tGc2f
 HqBIKW1N+C0omLQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX7qXZ4jJnqYVO
 2mtODg7XR1M04KiJIa80YN9AQHSwscImJPRevJh+R8TkuxdyAG27xd8nJPJzv1qLdEuBjxqP+u8
 ZXsUmUMoamOgB8d9yHEWro+CWYIZf/s=
X-Proofpoint-GUID: TsZkMePv7BybC_Pt-vpBt__nu4YL3U_Q
X-Proofpoint-ORIG-GUID: TsZkMePv7BybC_Pt-vpBt__nu4YL3U_Q
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf7de cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=cm27Pg_UAAAA:8 a=EUspDBNiAAAA:8 a=bSWYRtQkPsN6Q-GNILYA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX0tUBWTuGTSwc
 XBpw1bA33+ZnCS5yKVZMAhmPxekDOsZ1tXtZjc0Rlt2yTBiWoxOxS751pfANktTh/30qBoA+Cp8
 Zv8kAiLkFdQf8XrHrum1ZB/jn++tJ4hpM08dhaxePMQmMHEPqOzew+IyYCNJkQ0orpwad7WpUyO
 A671BMHATuSEnR9GFcpCxu0a+jH8iypy2mmLJiJzbOLZibrtw8ZY2S5/YjwWBNBLEdleX/TLqDD
 FEiX6kkN11VDWyVl4+Hs/oWn0XKVE0INzmxUpgV+JXKX8icxHTw5SA6HAZGP+4Q4pxTIhCvZ/oQ
 K0eqD0b1C2yvKwqZLQq9n9wC8kKIzvRIiiCkpeTGHaVeSBw49Qv5C92wJkCFrWcYjBkzbn7J01D
 KDDsQuLrSFzfl80fmXj167HH3Yx5t6eOx+e+hiFb1ef2UxIk+ghs0LxEPfX7Zr8t4JTgmYjd4bP
 ajJTH8R3vfU2ri5NDEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_051720_269660_23BF66AC 
X-CRM114-Status: GOOD (  13.80  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reported-by: Chen-Yu Tsai <wenst@chromium.org>
Closes: https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com/
Tested-by: Chen-Yu Tsai <wenst@chromium.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
FWIW this could work as the alternative to reverting "arm64: enable
HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
sailed...
---
 drivers/gpio/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 221f48e6c27681e7c750fd8dd60f0b72240feac1..b9fc4c1891268c2704159da30cbe27ca268b7260 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -2224,6 +2224,7 @@ config GPIO_SIM
 
 config GPIO_SHARED_PROXY
 	tristate "Proxy driver for non-exclusive GPIOs"
+	default y if USB_ONBOARD_DEV
 	default m
 	depends on GPIO_SHARED || COMPILE_TEST
 	select AUXILIARY_BUS

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


