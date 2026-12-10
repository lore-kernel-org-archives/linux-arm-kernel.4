Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64627606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iENHwQ/d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRHThIJF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pfq7TammJwitpE4HnZjxhbja9CPfevjiMD1PpZebSn8=; b=iENHwQ/dWc6q5+
	az4OyJIB4yT1erYM5P7M5ZOlW4V+xbyl0miQ3cQszH5PL0k2fHf1OJUUjkBuorSQ9EtvsJ+tIlqxB
	C289C/RdO4PlmHdGu2TE3q3vuBzSELcc45FUMB3GMeLU2QU/O7qcJnwz5rfm6YfwGJf3E3H/WZzej
	uE1YP57g1oXuwKz8jOYFXpqi1DgK5aYHWgZR4+rPmg5gBh1qVMp+27W/K1Rs5zzeQ0cjxOApAyYod
	HJ4MJM3ZCtvb8V1vxkbJyeeEj51LKImZSVRpQKJbR1eLjuPYBOuv4NzDgMqUjopqlIPJ2BgPquYXD
	qvGRfERz0cFhib++i8tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMO-0000000F0MV-1lMD;
	Thu, 10 Dec 2026 12:34:56 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdML-0000000F0KL-0kVk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:34:55 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f0481b35c9so15102255ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906092; x=1797510892; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pfq7TammJwitpE4HnZjxhbja9CPfevjiMD1PpZebSn8=;
        b=WRHThIJFcldJumpS+GSEPuxfAsvgWLcRrRfVEwHkbPBZbkIAz5NghsNuxAdSMYFnyV
         WRbx/JdTY6fquvVl55zLGbIgMOpVxSoLtz0nECdQeEme3nRngnuumJL79uLHQjilQ4U7
         PPlpf2p0YFdkHcloHILAPudL2TrkecY78Oaef5U7FkxZzZjH9rqYAF83bx7TB51eWSER
         oM3J67vtIIdgJXkhwmqCOPow4ZndrkKUadjcpGKGTZEMFC1JsMH2Qig3V8BzNF8pMC8r
         nCZNs/ONVHJXEvMNC/6ieb/mvm0pcBbDCCL82mXDE9/oJ9j2FLIAqeywpEgL5lyyJ8hS
         8ijw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906092; x=1797510892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pfq7TammJwitpE4HnZjxhbja9CPfevjiMD1PpZebSn8=;
        b=KCx2h8JSGMie7RiPzhhZMNkz5qitflPmfWENiUwr4e7NLc2w5Mia+UZ7KdybuVJMLH
         A5lqqrhOvF6tYmCaZL0aiTAPKCshoFU3dANRuV2nmGjJ7TnPKX0OWpCrjOk0NvHHnK0L
         FEIflichkoX0TawrOsGYunWcbpBdUPLl78r+liAGmYxfV97UZVdwDlAGZ/T7p9dTs6lR
         Otf+ecY5R9w6XY97SxRjojkZ+7SBZ4mfH97frbXFp/VDt3/KeYLYpBhZclu0V8/zSVWV
         ThlbRofAOkaP505elHSkCLKyAguAspjLt12gFeSn9I/9cWqJA7ekNUnaIBP7Md1jdA8B
         8ZPQ==
X-Forwarded-Encrypted: i=1; AL+hErFh9UQ85SkBZSXCyvfMJqx2kOov2lCjdXBFR3WTdkNDGyqhw+jp+nsmBU23SbVBqYCEbRnBe9H7wAuE2Ejd/u+f@lists.infradead.org
X-Gm-Message-State: AB4q+uFt5dUti002UwBZQplLQoHv0GvNtOHDDWbzNj4qdy9bQVp7p3NU
	9FR/+aMzFdUFJp0mE1AnwWvkPxZCFuNN8Xcw/7gbij2+tVy/yIwUjDiu
X-Gm-Gg: AZFdTZc7nCZPdc427wFf9seJp4v1VLu5pWVRueDlkmBSdYN+iU/mf4/tE1kBS63ZXjb
	lNn7KQuTGnYq5COhhqe1URmO6wCcPsS86rrswM9672xAfq0fw6Je7qhCtHWubBkyPHc0eJtayRU
	qle/AeV49t9TWND160Q5zlqeQoJZdYDl6S3CPfK46oKdrbzaSQmLvxqXQ8t1mHcv2ZMK5g5raDd
	/qB9q1SNqn7StHLLmJIUYnH+jCt7W0c/rdz1cn7c7hrrwq/CthZV/+J97HsnA0m7YnY0C3/JY93
	VfU7qZajhIap01CfMjw+m5qCMJEtw9Ijk1BiM7n6uwZoEwj820axnlhPBAFmV1y+n+/h6//iY3+
	43NdJgIy/6IJfk+c/uTknAP5NX9y9eOHQzbqGdpDmaoznXrLMh92vpQQOeWIcvBBGfU69zrXdL/
	z1VDOfsGKW4RcD0AxS+2sL3zMWITSzraKTWSs6q3Pg+ZrcHEmGcgr9xVHm80uyQlV9385eE+WjZ
	h7V5kZWyQStfiiQKAGnsWg7Pka/ovR2+oDgSZyZa/oFOm2IGWLQ2X1dZIvMQZcLo9hj+SWLbYWn
	T2+MKmtFFkXH67+uorVJKh+rW3pZ
X-Received: by 2002:a17:902:e943:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f42c34ab0bmr56071415ad.2.1796906092176;
        Thu, 10 Dec 2026 04:34:52 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:51 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 3/3] ptp: document PHC mmap and add a selftest
Date: Thu, 10 Dec 2026 20:34:21 +0800
Message-Id: <20261210123421.2340826-4-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043453_224713_750A34B1 
X-CRM114-Status: GOOD (  26.76  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the shared-memory mmap interface in ptp.rst and add a selftest
that maps /dev/ptp_mmapN, interpolates the PHC time via the system
counter (cntvct_el0 on arm64, TSC on x86), and checks it is non-zero
and monotonic.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 Documentation/driver-api/ptp.rst            |  21 +++
 tools/testing/selftests/ptp/Makefile        |   2 +-
 tools/testing/selftests/ptp/phc_mmap_test.c | 148 ++++++++++++++++++++
 3 files changed, 170 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/ptp/phc_mmap_test.c

diff --git a/Documentation/driver-api/ptp.rst b/Documentation/driver-api/ptp.rst
index 5e033c3b11b3..96ac51f7e1cc 100644
--- a/Documentation/driver-api/ptp.rst
+++ b/Documentation/driver-api/ptp.rst
@@ -26,6 +26,27 @@ PTP hardware clock infrastructure for Linux
     - Low Pass Filter (LPF) access from user space
     - Synchronization of the Linux system time via the PPS subsystem
 
+PTP clock shared-memory mmap
+============================
+
+   When a PTP clock driver sets the ``has_mmap`` flag in its
+   ``ptp_clock_info`` and implements a cross-timestamp callback
+   (``getcrosststamp``), the PTP core additionally exposes a read-only
+   miscdevice (``/dev/ptp_mmapN``) for that clock.  Its single page is
+   laid out as ``struct phc_mmap_abi`` (see
+   ``include/uapi/linux/phc_mmap.h``) and is refreshed periodically
+   by the kernel.
+
+   Userspace maps the page with ``mmap()`` and reads the PHC time
+   without a system call, interpolating the last refreshed
+   ``counter_value``/``time_sec`` pair up to "now" via the system
+   clocksource counter (``cntvct_el0`` on arm64, the TSC on x86_64).
+
+   This is intended for applications that need a low-latency,
+   zero-syscall PHC timestamp; the trade-off is a small interpolation
+   error, bounded by the refresh period and the drift between the CPU
+   counter and the PHC.
+
 PTP hardware clock kernel API
 =============================
 
diff --git a/tools/testing/selftests/ptp/Makefile b/tools/testing/selftests/ptp/Makefile
index 8f57f88ecadd..2c3764aa3fe7 100644
--- a/tools/testing/selftests/ptp/Makefile
+++ b/tools/testing/selftests/ptp/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 CFLAGS += $(KHDR_INCLUDES)
-TEST_GEN_PROGS := testptp
+TEST_GEN_PROGS := testptp phc_mmap_test
 LDLIBS += -lrt
 TEST_PROGS = phc.sh
 
diff --git a/tools/testing/selftests/ptp/phc_mmap_test.c b/tools/testing/selftests/ptp/phc_mmap_test.c
new file mode 100644
index 000000000000..963fae0dc897
--- /dev/null
+++ b/tools/testing/selftests/ptp/phc_mmap_test.c
@@ -0,0 +1,148 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * PHC shared-memory mmap test.
+ *
+ * Maps the phc_mmap_abi page exposed by a PTP hardware clock and reads the PHC
+ * time without a system call, interpolating via the CPU counter.  Verifies the
+ * read time is non-zero and monotonic non-decreasing.
+ *
+ * Usage: phc_mmap_test <device> [count]
+ *   <device>  e.g. /dev/ptp_mmap0
+ */
+#include <errno.h>
+#include <endian.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#include <linux/phc_mmap.h>
+
+#define NSEC_PER_SEC 1000000000ULL
+
+/*
+ * Read the system counter used for interpolation.  The counter to read is
+ * determined by the architecture: cntvct_el0 on arm64, the TSC on x86_64.
+ */
+static inline uint64_t read_counter(void)
+{
+#ifdef __aarch64__
+	uint64_t v;
+
+	asm volatile("mrs %0, cntvct_el0" : "=r"(v));
+	return v;
+#elif defined(__x86_64__)
+	uint32_t lo, hi;
+
+	asm volatile("rdtsc" : "=a"(lo), "=d"(hi));
+	return ((uint64_t)hi << 32) | lo;
+#else
+	return 0;
+#endif
+}
+
+/*
+ * Read the PHC time (ns) from the shared phc_mmap_abi page, interpolating the
+ * stale counter/time pair up to "now" using the system counter.
+ */
+static uint64_t read_phc_ns(struct phc_mmap_abi *abi)
+{
+	uint32_t seq0, seq1;
+	uint64_t counter_value, time_sec, time_frac_sec;
+	uint64_t period_frac, sec_hi, frac_lo, nsec;
+	uint8_t period_shift;
+	uint64_t delta, cur_counter;
+	unsigned __int128 pfx;
+
+	do {
+		seq0 = __atomic_load_n(&abi->seq_count, __ATOMIC_ACQUIRE) & ~1u;
+		counter_value = le64toh(__atomic_load_n(&abi->counter_value,
+						       __ATOMIC_RELAXED));
+		time_sec = le64toh(__atomic_load_n(&abi->time_sec,
+						   __ATOMIC_RELAXED));
+		time_frac_sec = le64toh(__atomic_load_n(&abi->time_frac_sec,
+							__ATOMIC_RELAXED));
+		period_frac = le64toh(__atomic_load_n(&abi->counter_period_frac_sec,
+						      __ATOMIC_RELAXED));
+		period_shift = __atomic_load_n(&abi->counter_period_shift,
+					       __ATOMIC_RELAXED);
+		seq1 = __atomic_load_n(&abi->seq_count, __ATOMIC_ACQUIRE);
+	} while (seq0 != seq1);
+
+	cur_counter = read_counter();
+	delta = (cur_counter >= counter_value) ?
+		cur_counter - counter_value : 0;
+
+	/*
+	 * Interpolate: seconds since the snapshot = delta * period_frac >> shift,
+	 * held as a 128-bit fixed point (high 64 bits = seconds, low 64 bits =
+	 * fraction of a second in units of 1/2^64).
+	 */
+	pfx = (unsigned __int128)delta * period_frac;
+	pfx >>= period_shift;
+	pfx += time_frac_sec;
+	sec_hi = pfx >> 64;
+	frac_lo = (uint64_t)pfx;
+	nsec = (uint64_t)(((unsigned __int128)frac_lo * NSEC_PER_SEC) >> 64);
+
+	return (time_sec + sec_hi) * NSEC_PER_SEC + nsec;
+}
+
+int main(int argc, char **argv)
+{
+	struct phc_mmap_abi *abi;
+	const char *dev;
+	long count = 1000;
+	long i;
+	uint64_t prev, cur;
+	int fd;
+	int violations = 0, zero_reads = 0;
+
+	if (argc < 2) {
+		fprintf(stderr, "Usage: %s <device> [count]\n", argv[0]);
+		return 1;
+	}
+	dev = argv[1];
+	if (argc >= 3)
+		count = strtol(argv[2], NULL, 10);
+	if (count <= 0)
+		count = 1000;
+
+	fd = open(dev, O_RDONLY);
+	if (fd < 0) {
+		perror("open");
+		return 1;
+	}
+
+	abi = mmap(NULL, getpagesize(), PROT_READ, MAP_SHARED, fd, 0);
+	if (abi == MAP_FAILED) {
+		perror("mmap");
+		close(fd);
+		return 1;
+	}
+
+	prev = read_phc_ns(abi);
+	for (i = 0; i < count; i++) {
+		cur = read_phc_ns(abi);
+		if (cur == 0)
+			zero_reads++;
+		if (cur < prev)
+			violations++;
+		prev = cur;
+	}
+
+	printf("device    : %s\n", dev);
+	printf("samples   : %ld\n", count);
+	printf("last      : %" PRIu64 " ns\n", prev);
+	printf("zero reads: %d\n", zero_reads);
+	printf("violations: %d\n", violations);
+
+	munmap(abi, getpagesize());
+	close(fd);
+
+	return (zero_reads || violations) ? 1 : 0;
+}
-- 
2.34.1


