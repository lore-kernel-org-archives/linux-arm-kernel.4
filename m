Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4ABC606A698
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 10:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPo0FzBS;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=kFtZKGar
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EgFR0aZphj0n/fJZlc97CUpqpw13XiM9fxGGwEMsQbc=; b=yPo0FzBSvLJNkk
	IkeOKwmg2YU908TGowPmTzk0OvEW8X7dS/SMmfHtiSQAn0dKiUp+N+MsHpY5Oxrgt7+CCiUqNv1zk
	lscD26Xe7Y/FdLOlda1gABLvoGiIOd+ShWE137Cw+ftSVGZDPONP5Fe+Wc2ohPyFSvg7UFACn9nCq
	cNsWY0nCifvdIYumAHVa2yN4m/eHjOuzRPqGo2QHDTnPXsqW/h/5n/1BATy2fskoC8zYhUh2jqCfV
	t24NOGOy5LsqtPfGem8ASHSRyznSNQxhaLvnE+mN8AcxKr6bp4B9tnUoXk/V6+0Wu0N+FjSwB8CLU
	6TVSXLwi+fqRQG57j7LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD1C-00000007B3S-3Tpo;
	Thu, 31 Dec 2026 10:04:22 +0000
Received: from st-2003f-snip6-5.eps.apple.com ([2a01:b747:3001:200::38] helo=outbound.st.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD1A-00000007B0c-1APz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 10:04:21 +0000
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 199E918002C2;
	Thu, 31 Dec 2026 10:04:18 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-b91a-7f0d-a6ff-4b3d976a8feb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711459; x=1830247459; bh=EgFR0aZphj0n/fJZlc97CUpqpw13XiM9fxGGwEMsQbc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=kFtZKGarNGzC9AUdTmvXPEoUAuJA0oJyDpsY/A41CtknnPqd2F3Ers/1xARJTbIVCfnaJwLCjyBVGl8HngHrNcPTDXi3BzHM1DYdZAAZGioEtsV+aFsG8cIPn12FtxPWn6xLbsZdD7WFxVfmt0MtK64w4W9DWvf8VvUbbcBSNGwoWt8MNSBt3BgjQIiKIDTK0XzYDuEMQ8Dlt5k7Vwq0WOeO/K5WHX9u/JoX+kPzhv+mV56RCPO4eajT5vZQuYGeQL7HulSnj+ayAfjzED+7NA5JgfBEATjr9JtFxe7pvbbrCVOgBhP7+0KwduF0jcZ/OMwdXBmXIchRPy1PNUZllw==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id 4ED0C180022A;
	Thu, 31 Dec 2026 10:04:16 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 7/7] arm64: defconfig: enable USB_ROLES_GPIO_HS_SWITCH
Date: Thu, 31 Dec 2026 02:03:13 -0800
Message-ID: <20261231100313.16933-8-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231100313.16933-1-tingsyscl@icloud.com>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX47C3xVuus+As
 Rff6oWgHZqGWCLLTDr8Gl2kEHSKp8LJWL8+KatIGfsiNWVqkjNVGi0zPaRbzNfcL5EzpEbCt8GX
 ZnExYwKohNGzkLw2Q9d7Ff302M20unw=
X-Proofpoint-ORIG-GUID: dddHTxSbG133-vH3T8aRV4_hQW4baLqc
X-Proofpoint-GUID: dddHTxSbG133-vH3T8aRV4_hQW4baLqc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX4bF2uuuJ2naY
 ySWh4o0n1MKn0qTZ0GhkOo4KiFHeIeDKB4+fucyiP4c6S1HXKBNfI5nebI4kv2EW1c41eAD9ygX
 fLl7SHOnsyqkF7hl6ATYXng0qtEbUckQEEhryqtoGywxpQiUCWXlgIhP+6dASmw7Azg8T5loj0J
 fJnQ9O/OkbghvatUpv/J6nPLkd1Ouli5UgLQSDWdS+mcR+O//h2TP1tTsawZw5tLjt8jAOip6YA
 sWOsf9IOkqsdGRW2tBJOJ9CwRb+/PWawlzns3a+dTJAqfkc9gXTmVgSJU57a1s1FwoI41VVQR+c
 wIQDXeqc1m6v6b7WVO0Vsu36OZfPpszRV13XEFHAmbbxii78I674aVx1iXXiAM=
X-Authority-Info-Out: v=2.4 cv=SN/Xx+vH c=1 sm=1 tr=0 ts=6b3628a2
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=NVRLzpS9o0UsCidzZbzm:22 a=v3ZZPjhaAAAA:8 a=r6wCLnMQmBoIQa1eh_gA:9
X-JNJ: AAAAAAABGBXD8VCLTvGvhx+GQnZw73Fley0RkRlBX0+MmSNG9wXwuaMQsMYm9/MtzDDEEm
 PlRlnmEapoAHkVehuubI8B0TtmqwY87WFFQwC+vPGImf9NTWYCRTWMVIB/XjEvmaF4pmew
 QnmYnGM6ehUeAJSHdVJR3wup1O3MAD+QFUOdrT2cwiokX8ZO5TLAfMiffky0JihwIyyBBA
 GGDHfXqhdyKYMJGq0twD0RgyYgmLqnJC2Gk3FczfsR9U04exF7I5cbczBuems++EMyYxF+
 AdgHD+yNM6y2/q3sOVQKpWa/tbJFsYKtBbZ/4XqF02SPkgbRAL8Ttgl/KYtciwO001Ie+h
 5R29HBRMuu9OupqST4np+rrkrrKF7pSrdwkInoPWl0svTXtG0T5rA8GtrSrWMGks/FoOX3
 6ZXQM3ODha58lPjujKZJRZbwR4SjdGt6jkXWo2Nqk2g70kFfuztgUUuquagWi+W9YfUhHv
 33mgi+lQ7v0VTuvWYZCXj8GWiKzvKUGtC/POXUXHAMToluiVA5Uq+QUkMFuNhmg/WC0c/I
 CFyV5YayZPRLgcFORlPMqvM3dtUKxwRl1sxPfk5XG9pAtXrRE7V41VKjZSmTQocZZfEMkB
 DZdrBBrbxkuqT/AJciF3FtyZZKR6y/Al9hbBuZhts2krPAyOm4JknwpDYVA4qD1Z0faat8
 SQB+7pprp0OSR9g/gODnL23yehuKeWDv8dwlbu1oo8P44h2Id7XaO+aqp92vpazPJZUNn8
 sTokuhWNKIUeL/OilQvOX8jJ19fIB8gEGtjPLFLwhQniuvXxqZ8oblksBFOTkjn8KXlITm
 wtekZWGPwuA3suJ6F+Xg28rYpGJcdsclz88Mb6RVwj+2KzhrFrS/HdiCVZ4mzXQVJErZYb
 noSnCp/aK6/5k1Zv2uCCMxF6w1YYskKCggqnWcg5oHxzqp/kGxEJNwRU8LHg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_020420_404926_4D7B111E 
X-CRM114-Status: UNSURE (   8.44  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable CONFIG_USB_ROLES_GPIO_HS_SWITCH as a module for boards such as
HiKey960 that use a GPIO-controlled 2:1 USB High-Speed switch between
the USB controller, Type-C connector, and onboard USB hub.

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29..f470e39ad 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1288,6 +1288,7 @@ CONFIG_TYPEC_MUX_PS883X=m
 CONFIG_TYPEC_MUX_PTN36502=m
 CONFIG_TYPEC_MUX_WCD939X_USBSS=m
 CONFIG_TYPEC_DP_ALTMODE=m
+CONFIG_USB_ROLES_GPIO_HS_SWITCH=m
 CONFIG_MMC=y
 CONFIG_MMC_BLOCK_MINORS=32
 CONFIG_MMC_ARMMMCI=y
-- 
2.47.3


