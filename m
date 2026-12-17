Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF10606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2YDL4qzW;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fMHMM5Lm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aRyIen0GKNfbm3wuAMwoWYBOeLI+90HVKwiqjoP+lBE=; b=2YDL4qzW+a2MWf3TxbyfdIEmUk
	uEyxM+lViPeTLaswhxMkr2PPhECWyiYXhBOr1YiCJTPetIZCLPzl5n3vuxBguPMQNBin61PphR4MA
	8H0460rMb6KODCzQ1aVzkfjJNJ8JNOhwAGUC4e9f9b6QZK3XKk4vbcnBjLNS6v3boS9IfKFUKaajZ
	DC+ah3oqBQQuRjaGVJcy+FIMA7+mnGsWmkJHQAUJllJEQiWLPjBUDle8cDJa5fvK4IU0XiepaAA1C
	GF0tluVnqax74fGQU7PygGxbCeGg7gPBSe6mTfkUPREgb046Y+JfUWAY0bV3mDoS8U5WDbLj/k0vN
	Rvha9pAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDmH-0000000HFdd-1PWl;
	Thu, 17 Dec 2026 15:52:21 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDmD-0000000HFci-3s0w
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:52:19 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso534301f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 07:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797522736; x=1798127536; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aRyIen0GKNfbm3wuAMwoWYBOeLI+90HVKwiqjoP+lBE=;
        b=fMHMM5Lmbi23Y0eOeIzt89YJK2j4FJlUqBWjCD0eiy+HEtDHiyvFUG/ijE4WUB35C8
         EJuUJgMHuSmbAvNhWt4h4dLpcNjFXmi5nTNuh3wykx1AFFZv3Lv0BeLXalX7mJImek4O
         68HB9ZTexHay+pJBJkkvaa4hzhd8043uZEcgmFlEfFWzuT1gvjQWrzSccInn28Zm5icg
         oPR7IeNhuhq32QIaAtwAhrIsl8mLgT8foGENpXXmJX+D8Kf0T+Q9rI4++RIKRj8VaHrb
         dYZt3NuxfKo/bYZfs+GgK8+DKi4i7CPk6a8pzNXDPElI9XAsEa15n1KkhxYmvc8PPGL7
         BhkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522736; x=1798127536;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aRyIen0GKNfbm3wuAMwoWYBOeLI+90HVKwiqjoP+lBE=;
        b=2s3Nh/9eRfWytWeZVGJRO6vgOUYpUldjfXF242gi3+gYlkcS4DT+XGkQyuC8j3RbTs
         I7TEH1UpBwDc9fas4LbuKrslK0VO7rJFx4g1BPdPr2NTfGhi2dS++skUkRbVNmHtME8g
         zq2pzZvqOWtjq7wTZ+Upay/qWqPb2rQt6UseKUMp3eU4i3KRJMOFwuQLdsFtVeo0XT4H
         JFOTuc9F4hOR91DjbrhDuhfapv1vzAycl/pf7USNLmTiiIG9vO/F1SQqlgNiq5ul5DP9
         q3XUpM6n9suhJqPR4g8lT5Qh7yJg0Xv6MyJxYXCKuJmme0zIQylmF7Iwbmkgi2VItiBL
         Y21w==
X-Forwarded-Encrypted: i=1; AL+hErGaWZYlUo2wRLzMX/a/J98m5zwOFRzayaEB/juK2e1F+8q2GPzdqgIWAmIQN34Zr/nBEjHauu+BpJ6zkQXxgvdG@lists.infradead.org
X-Gm-Message-State: AB4q+uHztci6YDZRTg7WeQbXvUdsnWmhGCUP1DbhDohyitBTj6j5lXWT
	BYS5K+1LB7v0E5gTDeNUcpMqXySMSY+Q94VhX7k+5ZPWx7N/JMegV5bxxgGN0XQO9Dg=
X-Gm-Gg: AZFdTZdYU3RdmlepRSqVRZUFQioL/QwU3Js9Y/3Vudhut7ccWxMc92K+5YdXjG11cJc
	YXPEyD/ipYZG6qRPVGOLV8Erjybfe50wKFJnx+6n3q1wae39ZFohS2bCWGh0QvpKj9rJauACOPt
	24ERviR7uMI6oT5kblOCQA3WLOFYRPXORRKkNwZV9XdYtyZcM2BDzY23RLqmnfe1xDYrEV/it1M
	i2eR//jOPwqR7k8ASAvuVFIp4oULnRXucKWbVGsrP/XOcsoORR3P29b/27D97nzAS+9O7rzZOXc
	RbCVs865YlvyYNHip2ppV8XNxM/yZmx+wtmp6yzQp1+hrk6uKVSKRP5EZhpSyIGVWAt70OfaRem
	Z0/8H3WYJp5iZMZLYCmbTj3FLkKbgt6HnuR6Gfy9c5VCB//RnKi3ZoBmHqHikjSw6/5Kj6kHdnl
	/1jSTmFeI6dqAJmC8VJqzp10eWpm/cwe0sPwMYxOs8VPWJ03/XaYc7uGKj+Jor2mFaWVW1hzGty
	HKxfHA9F5iQohV8FL9vo39RBpxHLjGyRiAs8fE6zKzWwOsbxucXqBF4IcRzAQqR4exIsdZYANFR
	PrRumESSoxjaA1ejeem0DvtKYcwOTSZh8GdFVv6G3xOUXhREIiw0uUvADcUAEiGxGQSApA==
X-Received: by 2002:a05:6000:4a17:b0:4e5:b38:b72e with SMTP id ffacd0b85a97d-4ec1dc6aa40mr4240174f8f.52.1797522735493;
        Thu, 17 Dec 2026 07:52:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec1eaea34bsm5300629f8f.21.2026.12.17.07.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 16:52:07 +0100
Subject: [PATCH] rtc: meson-vrtc: arm the wake-up alarm at power-off
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORuwZWzgq4iHLM22iLbSdFMYe
 /dVPX6H/9/AJKsYXJoNsqxqmmKFOzXAM8VJUEM1+LPvnHc90vORJmW0eSkhvSPmwuhpCC1T2/W
 BoKavLKN+ftvr7W9bhrtw+b5g3w/TQIrReAAAAA==
X-Change-ID: 20261217-amlogic-shutdown-rtc-2abd4ca467da
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2351; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4omSWi1CUBTkuHK0Jm4PvkCZsoNIqJ1DkMu03HwIToU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqrHq3k4Nq7bwqWJn+nrvwhMWp52bp7LeJ6qdf3tCpd
 fEs9treUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIlIr2JkaI1ZluyS1hF7tN2j
 7HD36o13vvpOyA22e7PK7mDVmWX3ZzAyvJ/LvzXBqNSM01nLaaWk1qk2vobip2Fua7Yt2nVE43s
 IDwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_075218_146357_3EA645CA 
X-CRM114-Status: GOOD (  15.47  )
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware of Amlogic's system control processor wakes the system the
number of seconds in AO_DEBUG_REG2 after it goes down. The driver writes
it at suspend only, so an alarm set before a power-off, such as with
"rtcwake -m off", never powers the system back on.

Arm the alarm in the shutdown callback as well, at power-off only: on
reboot, the register would keep an alarm for the next power-off.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Tested with "rtcwake -m off -s 30" on an AML-S905X-CC with Amlogic's
SCP and on an AML-S905D3-CC with a custom SCP.
---
 drivers/rtc/rtc-meson-vrtc.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-meson-vrtc.c b/drivers/rtc/rtc-meson-vrtc.c
index e5f9f05ffee0..bf85f13dd63c 100644
--- a/drivers/rtc/rtc-meson-vrtc.c
+++ b/drivers/rtc/rtc-meson-vrtc.c
@@ -86,7 +86,8 @@ static int meson_vrtc_probe(struct platform_device *pdev)
 	return devm_rtc_register_device(rtc);
 }
 
-static int __maybe_unused meson_vrtc_suspend(struct device *dev)
+/* Hand the pending alarm to the firmware, which wakes the system that many seconds later. */
+static void meson_vrtc_arm_wakeup(struct device *dev)
 {
 	struct meson_vrtc_data *vrtc = dev_get_drvdata(dev);
 
@@ -111,6 +112,11 @@ static int __maybe_unused meson_vrtc_suspend(struct device *dev)
 				alarm_secs);
 		}
 	}
+}
+
+static int __maybe_unused meson_vrtc_suspend(struct device *dev)
+{
+	meson_vrtc_arm_wakeup(dev);
 
 	return 0;
 }
@@ -135,8 +141,16 @@ static const struct of_device_id meson_vrtc_dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, meson_vrtc_dt_match);
 
+/* The firmware keeps the alarm through power-off and powers the system back on. */
+static void meson_vrtc_shutdown(struct platform_device *pdev)
+{
+	if (system_state == SYSTEM_POWER_OFF)
+		meson_vrtc_arm_wakeup(&pdev->dev);
+}
+
 static struct platform_driver meson_vrtc_driver = {
 	.probe = meson_vrtc_probe,
+	.shutdown = meson_vrtc_shutdown,
 	.driver = {
 		.name = "meson-vrtc",
 		.of_match_table = meson_vrtc_dt_match,

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261217-amlogic-shutdown-rtc-2abd4ca467da

Best regards,
--  
Jerome


