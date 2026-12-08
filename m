Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6E7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2qdGQO2E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=L3Z69e1/;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=n/HFUGCv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sDJAi0c5TgXLvjsqrwDx5Q+6yn/VEv7p5J2/5qhpFy8=; b=2qdGQO2EK2ChTO
	1MnYL6ZyulZuQ63BHnmNw0RO85LbYmDvXngtf5hSz7pMRAZRH/J/eSKcoGzWABPgR3QrKvW5RVks6
	Jwne2e4jDy03sAOzTdHNwDTBngx/UwSEH+XPG3SKlpWai0VrDl/5M0ze4k7cdGszxE6WcaMxdK2Xz
	DeVUkk77TU6nZOEkkDbyB99nu3oj1lMQznVMycmqj9e4xIFo1+x+CK4wONb5pHgm0TXLpY5GEoabg
	2kn0xYRsas74dwSwFtnmrcmqq+zzPrNpbHcwuWrXtbj3siUKk6ul9hLpnMKCnRuv7K6ICll4tIusk
	sZvD8Cy8W6iHNH2km8fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0vu-0000000A9fi-1quV;
	Tue, 08 Dec 2026 19:33:02 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0vW-0000000A9Ni-2EPD
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 19:32:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=sDJAi0c5TgXLvjsqrwDx5Q+6yn/VEv7p5J2/5qhpFy8=; b=L3Z69e1/Wro6yzjlp02nbO59Rd
	xPAv9awro+1Tg60rKGZwJ7245gnZWKricERCOUIAsjFYDtVTgfjFTUBES0GO93OvTOCL1siztzsDU
	vtr8E3+JRhRxwov7YcjQwJPLLigD/AUY3H/Ka7MAe7PvpvcGedRQ/vUsUEHf9c0d1nRIg3ZreLFTR
	0Ny2njV3i0Vm/NCrCbJ3dyeA19ed4/TSEvP3+kyLh4tChHHi2re6Losf1bRllibqpezMI1rF0jKzy
	tTFuUxTKDpJKvWMK8nvtLw5z7Lwijyfq1zy7ELwXNd8+fjabVXJZVkq0oAa049IafXEO0kB3tT/Nx
	jz5/ftog==;
Received: from fanzine2.igalia.com ([213.97.179.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0vS-0000000082N-08G9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:32:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=sDJAi0c5TgXLvjsqrwDx5Q+6yn/VEv7p5J2/5qhpFy8=; t=1796758353; x=2112118353; 
	b=n/HFUGCvNmgYOiB5ybVZ9OmppXqTTlWmxiU0pwIv4enPBFMqFr9L+seYMpB9wmmYHr1vZD70A/B
	4ttgB4W+wHSR6Eepu9+kSYs80fVE82hoMXTMc3CTaJ2JjjPG3eOSQBzcSDlW7FOzV1ygiCXyIDO8w
	yqc6QxChQts1M/E+JYfibwxCQToiU4b+Qb6+0Wvb8LzUw3seuTIOVOM2kTiqhifFVXmm/rJ/OZh1X
	DsmrRFler4ANO67VHKPzWjBoo6XsHVJSUaPn7al0WrFbcDSsllgjCrxgDajSWE2Q8t714CeKhMDxB
	74pshfIPsN+r2FdY6UzhItcgt7mLfcI8luGg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xb0vN-00000003cRA-0SvB;
	Tue, 08 Dec 2026 20:32:29 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Tue, 08 Dec 2026 16:31:39 -0300
Subject: [PATCH v11 15/16] perf: Add an option for common table for
 build_tables()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-tonyk-syscall_table-v11-15-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
To: Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmanon <arnd@arndb.de>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 linux-alpha@vger.kernel.org, linux-s390@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 linux-mips@vger.kernel.org, sparclinux@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
 Magnus Lindholm <linmag7@gmail.com>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_193233_992289_00E26C7C 
X-CRM114-Status: GOOD (  13.01  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

build_tables() parses the syscall table files for perf. Add an argument for
concatenating a common table to the local arch table. This is useful for
architectures that have moved to the new common syscall table.

While here, add an extra [[:space:]]+ for the ABIs parsing to ensure that
it doesn't match substrings.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 tools/perf/trace/beauty/syscalltbl.sh | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/tools/perf/trace/beauty/syscalltbl.sh b/tools/perf/trace/beauty/syscalltbl.sh
index e70a8c79e019..241ca2447a0a 100755
--- a/tools/perf/trace/beauty/syscalltbl.sh
+++ b/tools/perf/trace/beauty/syscalltbl.sh
@@ -36,14 +36,24 @@ build_tables() {
 	outfile="$2"
 	abis=$(echo "($3)" | tr ',' '|')
 	e_machine="$4"
+	common_tbl="$5"
 
 	if [ ! -f "$infile" ]
 	then
 		echo "Missing file $infile"
 		exit 1
 	fi
+
+	# if there's a common syscall table, join to the arch table
+	if [ -f "$common_tbl" ]
+	then
+		aux_file=$(mktemp /tmp/syscalltbl.XXXXXX)
+		cat "$common_tbl" "$infile" > "$aux_file"
+		infile="$aux_file"
+	fi
+
 	sorted_table=$(mktemp /tmp/syscalltbl.XXXXXX)
-	grep -E "^[0-9]+[[:space:]]+$abis" "$infile" | sort -n > "$sorted_table"
+	grep -E "^[0-9]+[[:space:]]+$abis[[:space:]]+" "$infile" | sort -n > "$sorted_table"
 
 	echo "static const char *const syscall_num_to_name_${e_machine}[] = {" >> "$outfile"
 	# the params are: nr abi name entry compat
@@ -60,13 +70,15 @@ build_tables() {
 	# those without. This default behavior of sort differs from that of
 	# strcmp used at runtime. Use sed to strip the trailing 0s suffix
 	# afterwards.
-	grep -E "^[0-9]+[[:space:]]+$abis" "$infile" | awk '{printf $3; for (i = length($3); i < 20; i++) { printf "0"; }; print " " $1}'| sort | sed 's/\([a-zA-Z1-9]\+\)0\+ \([0-9]\+\)/\1 \2/' > "$sorted_table"
+	grep -E "^[0-9]+[[:space:]]+$abis[[:space:]]+" "$infile" | awk '{printf $3; for (i = length($3); i < 20; i++) { printf "0"; }; print " " $1}'| sort | sed 's/\([a-zA-Z1-9]\+\)0\+ \([0-9]\+\)/\1 \2/' > "$sorted_table"
 	while read -r name nr; do
 		echo "	$nr,	/* $name */" >> "$outfile"
 	done < "$sorted_table"
 	echo "};" >> "$outfile"
 
 	rm -f "$sorted_table"
+
+	[ -z "$aux_file" ] || rm -f "$aux_file"
 }
 
 rm -f "$outfile"

-- 
2.56.1


